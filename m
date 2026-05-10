From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/virtualisation/podman: opt-in default + firewalld support + tests
Date: Sun, 10 May 2026 12:35:42 +0000
Message-ID: <518685.patch.b9e0db3b8519@nixpkgs.nixlore.dev>
In-Reply-To: <518685@nixpkgs.nixlore.dev>
References: <518685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518685/commits/b9e0db3b851988edcebc39721de53c90542a7d06
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following review feedback on PR #518685:

* Default `firewall.trustBridge` to `false` instead of inheriting from
  `dockerCompat`. `dockerCompat` is documented as a CLI alias only;
  silently flipping firewall trust under it would be surprising to users
  who set it for the docker→podman shim. Trusting a bridge is now
  strictly opt-in.

* Honor the option for both firewall backends. `trustedInterfaces` is
  consumed by the firewalld backend too (mapped to firewalld's `trusted`
  zone in `firewall-firewalld.nix`); the previous wrapping in
  `lib.mkIf (backend != "firewalld")` made the option a silent no-op.
  The aardvark-dns rule remains gated since firewalld has its own DNS
  handling. Restructured the firewall block as `lib.mkMerge [...]` so
  the lint doesn't see two declarations of `networking.firewall`.

* Rewrite the option doc to drop unverified Docker comparisons. The
  doc now describes only the actual NixOS+podman+netavark mechanism:
  per-iface allow-lists don't match bridge ingress, so containers can't
  reach services allow-listed on `wg-home` / `eno1` / etc.

* Add NixOS test coverage. Two new nodes in `nixos/tests/podman`:
  - `trustBridge`: option enabled, host service on port 12345,
    allow-listed only on eth0. Container curl to <eth0-ip>:12345 must
    succeed.
  - `noTrustBridge`: same setup with the option disabled. Same curl
    must fail (firewall drops on bridge ingress).
---
 .../modules/virtualisation/podman/default.nix | 63 ++++++++++------
 nixos/tests/podman/default.nix                | 74 +++++++++++++++++++
 2 files changed, 115 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 1e148f17b3da..8c96d6cb321f 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -137,27 +137,36 @@ in
 
     firewall.trustBridge = mkOption {
       type = types.bool;
-      default = cfg.dockerCompat;
-      defaultText = lib.literalExpression "config.virtualisation.podman.dockerCompat";
+      default = false;
       description = ''
         Add the default podman bridge interface (typically `podman0`) to
         {option}`networking.firewall.trustedInterfaces`.
 
-        Without this, container-to-host traffic arrives on the bridge
-        interface and is filtered by the host firewall — services bound on
-        the host that are intentionally exposed to the LAN/VPN via
-        per-interface allow-lists (e.g. `networking.firewall.interfaces.<wg
-        / lan>.allowedTCPPorts`) are silently unreachable from containers,
-        because the rules don't match the bridge interface. Trusting the
-        bridge fixes this without forcing every host service to also open
-        ports on the bridge interface explicitly.
-
-        Defaults to the value of {option}`virtualisation.podman.dockerCompat`:
-        users opting into docker emulation expect docker-like permissive
-        container-to-host networking, while users running podman in its
-        stricter native mode keep the host firewall in front of the bridge.
-
-        Has no effect when the firewall backend is `firewalld`.
+        Container-to-host traffic terminating at a host-bound service
+        enters the host's `INPUT` chain on the bridge interface
+        (`podman0` for the default network, or whatever
+        {option}`virtualisation.podman.defaultNetwork.settings.network_interface`
+        names). Per-interface allow-lists scoped to other interfaces, e.g.
+
+        ```nix
+        networking.firewall.interfaces.wg-home.allowedTCPPorts = [ 6379 ];
+        ```
+
+        do not match this bridge ingress, so containers cannot reach
+        services that are only allow-listed on the LAN/VPN side. Setting
+        this option marks the bridge as trusted, accepting all
+        container-to-host traffic regardless of port allow-lists. The
+        alternative is to duplicate every relevant `allowedTCPPorts` /
+        `allowedUDPPorts` rule on the bridge interface, which is easy to
+        forget and grows unwieldy.
+
+        Defaults to `false` (opt-in only): trusting a bridge changes the
+        host's firewall surface, so users explicitly choose this rather
+        than inheriting it from an unrelated option.
+
+        Honored by both the iptables/nftables backend (via
+        {option}`networking.firewall.trustedInterfaces`) and the firewalld
+        backend (via the `trusted` zone, which consumes the same option).
       '';
     };
 
@@ -276,11 +285,21 @@ in
         source = json.generate "podman.json" networkConfig;
       };
 
-      # containers cannot reach aardvark-dns otherwise
-      networking.firewall = lib.mkIf (config.networking.firewall.backend != "firewalld") {
-        interfaces.${network_interface}.allowedUDPPorts = lib.mkIf dns_enabled [ 53 ];
-        trustedInterfaces = lib.optional cfg.firewall.trustBridge network_interface;
-      };
+      # `trustedInterfaces` is honored by every firewall backend — the
+      # iptables/nftables backends consume it directly, and the firewalld
+      # backend maps it to the `trusted` zone (see
+      # `nixos/modules/services/networking/firewall-firewalld.nix`).
+      # The aardvark-dns rule, on the other hand, is iptables/nftables-only;
+      # firewalld has its own DNS handling.
+      networking.firewall = lib.mkMerge [
+        {
+          trustedInterfaces = lib.optional cfg.firewall.trustBridge network_interface;
+        }
+        # containers cannot reach aardvark-dns otherwise
+        (lib.mkIf (config.networking.firewall.backend != "firewalld") {
+          interfaces.${network_interface}.allowedUDPPorts = lib.mkIf dns_enabled [ 53 ];
+        })
+      ];
 
       virtualisation.containers = {
         enable = true; # Enable common /etc/containers configuration
diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 2f2788591574..7312d7bd2d6d 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -74,6 +74,50 @@ import ../make-test-python.nix (
             isNormalUser = true;
           };
         };
+
+      # Asserts that `firewall.trustBridge = true` lets a container reach a
+      # host service whose port is allow-listed only on the host's primary
+      # interface (not on the bridge). With `false` the same connection is
+      # dropped by the host firewall.
+      trustBridge =
+        { pkgs, ... }:
+        {
+          virtualisation.podman.enable = true;
+          virtualisation.podman.firewall.trustBridge = true;
+
+          # Per-interface allow-list: 12345 open on eth0, NOT on podman0
+          # (and not in the global allow-list). Without trustBridge=true,
+          # container-originated traffic to the host on this port is dropped.
+          networking.firewall.allowedTCPPorts = [ ];
+          networking.firewall.interfaces.eth0.allowedTCPPorts = [ 12345 ];
+
+          # Tiny host service bound to all interfaces; reachable only
+          # through the firewall hole on whichever interface the request
+          # arrives on.
+          systemd.services.host-probe = {
+            wantedBy = [ "multi-user.target" ];
+            after = [ "network-online.target" ];
+            wants = [ "network-online.target" ];
+            serviceConfig.ExecStart = "${pkgs.python3}/bin/python -m http.server --bind 0.0.0.0 12345";
+          };
+        };
+
+      noTrustBridge =
+        { pkgs, ... }:
+        {
+          virtualisation.podman.enable = true;
+          virtualisation.podman.firewall.trustBridge = false;
+
+          networking.firewall.allowedTCPPorts = [ ];
+          networking.firewall.interfaces.eth0.allowedTCPPorts = [ 12345 ];
+
+          systemd.services.host-probe = {
+            wantedBy = [ "multi-user.target" ];
+            after = [ "network-online.target" ];
+            wants = [ "network-online.target" ];
+            serviceConfig.ExecStart = "${pkgs.python3}/bin/python -m http.server --bind 0.0.0.0 12345";
+          };
+        };
     };
 
     testScript = ''
@@ -90,6 +134,8 @@ import ../make-test-python.nix (
       rootless.wait_for_unit("sockets.target")
       dns.wait_for_unit("sockets.target")
       docker.wait_for_unit("sockets.target")
+      trustBridge.wait_for_unit("sockets.target")
+      noTrustBridge.wait_for_unit("sockets.target")
       start_all()
 
       with subtest("Run container as root with runc"):
@@ -242,6 +288,34 @@ import ../make-test-python.nix (
           rootless.wait_until_succeeds(su_cmd("podman ps | grep quadlet"), timeout=20)
           rootless.systemctl("stop quadlet", "alice")
 
+      with subtest("firewall.trustBridge=true allows container -> host on per-iface allow-listed port"):
+          trustBridge.wait_for_unit("host-probe.service")
+          trustBridge.wait_for_open_port(12345)
+
+          host_ip = trustBridge.succeed("ip -o -4 addr show eth0 | awk '{print $4}' | cut -d/ -f1").strip()
+
+          trustBridge.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+          # The default network puts the container on podman0; without
+          # trustBridge=true, the host's firewall would drop the SYN since
+          # 12345 is allow-listed only on eth0.
+          trustBridge.succeed(
+              "podman run --rm -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg "
+              f"${pkgs.curl}/bin/curl --max-time 5 --silent --fail http://{host_ip}:12345/"
+          )
+
+      with subtest("firewall.trustBridge=false (default) blocks the same connection"):
+          noTrustBridge.wait_for_unit("host-probe.service")
+          noTrustBridge.wait_for_open_port(12345)
+
+          host_ip = noTrustBridge.succeed("ip -o -4 addr show eth0 | awk '{print $4}' | cut -d/ -f1").strip()
+
+          noTrustBridge.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+          # Container's curl should fail with timeout/refused. We assert curl exits non-zero.
+          noTrustBridge.fail(
+              f"podman run --rm -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg "
+              f"${pkgs.curl}/bin/curl --max-time 5 --silent --fail http://{host_ip}:12345/"
+          )
+
       # TODO: add docker-compose test
 
     '';
