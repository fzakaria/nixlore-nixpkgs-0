From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/virtualisation/podman: add firewall.trustBridge option
Date: Sun, 10 May 2026 12:35:41 +0000
Message-ID: <518685.patch.c7d5e5cd3039@nixpkgs.nixlore.dev>
In-Reply-To: <518685@nixpkgs.nixlore.dev>
References: <518685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518685/commits/c7d5e5cd30392215672ed5c7099d8855ae55e765
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `virtualisation.podman.firewall.trustBridge` to the podman module so
the default bridge interface (`podman0`) can be added to
`networking.firewall.trustedInterfaces`.

Without this, container-to-host traffic arrives on the bridge and is
filtered by the host firewall. Services that are intentionally exposed
to the LAN/VPN via per-interface allow-lists (e.g.
`networking.firewall.interfaces.<wg-iface>.allowedTCPPorts`) are
silently unreachable from containers, because those rules don't match
the bridge interface. Trusting the bridge fixes this without forcing
every host service to additionally open ports on the bridge.

Defaults to the value of `virtualisation.podman.dockerCompat`: users
opting into docker emulation expect docker-like permissive
container-to-host networking. Users running podman in its stricter
native mode keep the host firewall in front of the bridge.

Has no effect when the firewall backend is `firewalld`.
---
 .../modules/virtualisation/podman/default.nix | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 248d89af41b4..1e148f17b3da 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -135,6 +135,32 @@ in
       '';
     };
 
+    firewall.trustBridge = mkOption {
+      type = types.bool;
+      default = cfg.dockerCompat;
+      defaultText = lib.literalExpression "config.virtualisation.podman.dockerCompat";
+      description = ''
+        Add the default podman bridge interface (typically `podman0`) to
+        {option}`networking.firewall.trustedInterfaces`.
+
+        Without this, container-to-host traffic arrives on the bridge
+        interface and is filtered by the host firewall — services bound on
+        the host that are intentionally exposed to the LAN/VPN via
+        per-interface allow-lists (e.g. `networking.firewall.interfaces.<wg
+        / lan>.allowedTCPPorts`) are silently unreachable from containers,
+        because the rules don't match the bridge interface. Trusting the
+        bridge fixes this without forcing every host service to also open
+        ports on the bridge interface explicitly.
+
+        Defaults to the value of {option}`virtualisation.podman.dockerCompat`:
+        users opting into docker emulation expect docker-like permissive
+        container-to-host networking, while users running podman in its
+        stricter native mode keep the host firewall in front of the bridge.
+
+        Has no effect when the firewall backend is `firewalld`.
+      '';
+    };
+
     autoPrune = {
       enable = mkOption {
         type = types.bool;
@@ -253,6 +279,7 @@ in
       # containers cannot reach aardvark-dns otherwise
       networking.firewall = lib.mkIf (config.networking.firewall.backend != "firewalld") {
         interfaces.${network_interface}.allowedUDPPorts = lib.mkIf dns_enabled [ 53 ];
+        trustedInterfaces = lib.optional cfg.firewall.trustBridge network_interface;
       };
 
       virtualisation.containers = {
