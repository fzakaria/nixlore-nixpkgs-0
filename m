From: "Jakob Stender Guldberg" <jakob1379@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: fix ssh rule for multiple clients
Date: Sat, 08 Aug 2026 09:37:42 +0000
Message-ID: <550440.patch.4c8f84138c16@nixpkgs.nixlore.dev>
In-Reply-To: <550440@nixpkgs.nixlore.dev>
References: <550440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550440/commits/4c8f84138c16f02620e1ee3f82b47918c6ea84b7
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/services/networking/netbird.nix | 97 +++++++++++++++++++
 nixos/tests/netbird.nix                       | 24 +++++
 3 files changed, 123 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d7c53bbdd4f9..2ce51b152028 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -599,6 +599,8 @@
 
 - `services.haste-server` has been removed because the `haste-server` package was dropped from Nixpkgs because the upstream was deleted.
 
+- `services.netbird` no longer lets the client daemon write {file}`/etc/ssh/ssh_config.d/99-netbird.conf` (`NB_DISABLE_SSH_CONFIG` now defaults to `true`); that file never took effect on NixOS, as {file}`/etc/ssh/ssh_config` does not include {file}`ssh_config.d`. Set [services.netbird.clients.\<name\>.ssh.enable](#opt-services.netbird.clients._name_.ssh.enable) if you relied on plain `ssh <netbird-peer>` using NetBird's JWT/SSO authentication; it adds a `Match` block gated on that client's own daemon reporting the target as a peer, and delegates host key verification for those hosts to the daemon.
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 1142a216ed4f..617d2a44ca61 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -197,6 +197,7 @@ in
                     NB_STATE_DIR = client.dir.state;
                     NB_CONFIG = "''${client.dir.state}/config.json";
                     NB_DAEMON_ADDR = "unix://''${client.dir.runtime}/sock";
+                    NB_DISABLE_SSH_CONFIG = mkOptionDefault "true";
                     NB_INTERFACE_NAME = client.interface;
                     NB_LOG_FILE = mkOptionDefault "console";
                     NB_LOG_LEVEL = client.logLevel;
@@ -295,6 +296,65 @@ in
                 description = "Log level of the NetBird daemon.";
               };
 
+              ssh.enable = mkOption {
+                type = bool;
+                default = false;
+                description = ''
+                  Routes `ssh <netbird-peer>` through NetBird's JWT/SSO authentication instead of
+                  letting it fall back to password authentication, by adding a `Match` block with
+                  `netbird ssh proxy` as a `ProxyCommand` to {file}`/etc/ssh/ssh_config`.
+
+                  The block applies only to hosts this client's own daemon reports as peers *and*
+                  which serve NetBird SSH, so it stays inert for everything else, including other
+                  clients' peers and peers running a plain `sshd`. Deciding that runs a subprocess
+                  and a daemon round trip on every `ssh` invocation on the machine - around 0.1s,
+                  capped at 2s per enabled client - which is why this is opt-in.
+
+                  Matched hosts get `StrictHostKeyChecking no` and `UserKnownHostsFile /dev/null`,
+                  as upstream's own snippet does. That is not a loss of verification: OpenSSH is
+                  talking to a local `netbird ssh proxy` process over stdio, and the real peer's
+                  host key is checked one hop further in, by the daemon.
+
+                  On a `hardened` client the daemon socket is restricted to `${client.user.group}`.
+                  Users outside that group cannot read it, so the check never matches for them:
+                  their `ssh` keeps its stock behaviour but does not get the SSO proxy either.
+                '';
+              };
+
+              ssh.matchScript = mkOption {
+                type = package;
+                internal = true;
+                default = pkgs.writeShellApplication {
+                  name = "${client.suffixedName}-ssh-match";
+                  runtimeInputs = with pkgs; [
+                    coreutils
+                    jq
+                  ];
+                  text = ''
+                    case "$1" in
+                      *[!a-zA-Z0-9.:_-]*) exit 1 ;;
+                    esac
+
+                    # runs on every ssh invocation: answer at once when the socket is missing
+                    # (daemon down) or unreadable (caller outside of ${client.user.group}),
+                    # rather than waiting out the `timeout` below
+                    test -S "${client.dir.runtime}/sock" || exit 1
+
+                    # ask this client's own daemon. `ssh detect` cannot answer this: it reads the
+                    # target's SSH banner, so the target decides, and it cannot tell two clients'
+                    # peers apart. ssh host names are case insensitive and may be fully qualified.
+                    NB_LOG_LEVEL=error timeout 2 ${getExe client.wrapper} status --json 2>/dev/null \
+                      | jq --exit-status --arg host "$1" \
+                        '($host | ascii_downcase | rtrimstr(".")) as $h
+                         | any(.peers.details[]?;
+                             ((.fqdn // "") | ascii_downcase | rtrimstr(".")) as $f
+                             | $f == $h or ($f | split(".")[0]) == $h
+                               or .netbirdIp == $h or .netbirdIpv6 == $h)' \
+                        >/dev/null
+                  '';
+                };
+              };
+
               ui.enable = mkOption {
                 type = bool;
                 default = nixosConfig.services.netbird.ui.enable;
@@ -437,6 +497,10 @@ in
               NB_STATE_DIR = client.dir.state;
               NB_CONFIG = "${client.dir.state}/config.json";
               NB_DAEMON_ADDR = "unix://${client.dir.runtime}/sock";
+              # upstream's writer targets a hardcoded /etc path (read-only under
+              # `hardened = true`, shared by all clients) and the unwrapped binary,
+              # `clients.<name>.ssh.enable` replaces it
+              NB_DISABLE_SSH_CONFIG = mkOptionDefault "true";
               NB_INTERFACE_NAME = client.interface;
               NB_LOG_FILE = mkOptionDefault "console";
               NB_LOG_LEVEL = client.logLevel;
@@ -571,6 +635,39 @@ in
         )
       );
 
+      # `/etc/ssh/ssh_config` does not include `ssh_config.d` on NixOS, so the snippet goes in
+      # directly.
+      #
+      # Both criteria must hold, and ssh evaluates them left to right, stopping at the first
+      # failure: the daemon lookup answers "is this one of my peers", then `ssh detect` answers
+      # "does it actually serve NetBird SSH" - which is off by default upstream, so without it the
+      # proxy would engage for plain-sshd peers and replace a working connection with an SSO
+      # prompt. `detect` alone would not do: it reads the target's own banner, so a lying host
+      # could select itself. Ordered this way a lying host can only fail the second criterion and
+      # opt itself out, which is the safe direction.
+      #
+      # The closing `Match all` restores global scope: `extraConfig` is shared, and without it this
+      # block would swallow whatever another module happens to append after it.
+      #
+      # Quoting `%h` covers ordinary host names. It is not a security boundary: ssh_config has no
+      # escaping, so a `Hostname` directive containing a single quote still reaches the shell.
+      # Host names from the command line are rejected by ssh itself (OpenSSH >= 9.6).
+      programs.ssh.extraConfig = concatStringsSep "" (
+        toClientList (
+          client:
+          optionalString client.ssh.enable ''
+            # NetBird JWT/SSO authentication for ${client.service.name}
+            Match exec "${getExe client.ssh.matchScript} '%h'" exec "${getExe client.wrapper} ssh detect '%h' '%p'"
+                ProxyCommand ${getExe client.wrapper} ssh proxy %h %p
+                UserKnownHostsFile /dev/null
+                StrictHostKeyChecking no
+                # otherwise every proxied connection warns about /dev/null known hosts
+                LogLevel ERROR
+            Match all
+          ''
+        )
+      );
+
       environment.etc = toClientAttrs (
         client:
         nameValuePair "${client.dir.baseName}/config.d/50-nixos.json" {
diff --git a/nixos/tests/netbird.nix b/nixos/tests/netbird.nix
index 2dae10e77017..0978dddfdfcd 100644
--- a/nixos/tests/netbird.nix
+++ b/nixos/tests/netbird.nix
@@ -11,6 +11,7 @@
       services.netbird = {
         enable = true;
         clients.custom.port = 51819;
+        clients.custom.ssh.enable = true;
         ui.enable = true;
       };
     };
@@ -87,6 +88,29 @@
 
     for name in instances:
       wait_until_rcode(node, f"{name} status |& grep -C20 Disconnected", 0, retries=5)
+
+    with subtest("ssh.enable gates the ProxyCommand on a daemon-backed peer lookup"):
+      node.succeed("grep -F 'netbird-custom ssh proxy %h %p' /etc/ssh/ssh_config")
+
+      # this VM never logs in, so the daemon reports no peers and the block must stay inert.
+      # `ssh -G` prints no `proxycommand` line at all unless one is configured; don't grep for
+      # "netbird", which a peer-shaped hostname echoes back on its own `hostname` line.
+      # `timeout` catches a lost fail-fast guard, `succeed` a Match block that breaks all ssh.
+      out = node.succeed("timeout 5 ssh -G node.netbird.cloud 2>/dev/null")
+      assert "proxycommand" not in out, f"block engaged for a non-peer:\n{out}"
+
+      # the other fail-closed path: no daemon to ask at all
+      node.succeed("systemctl stop netbird-custom.service")
+      node.wait_until_fails("test -S /var/run/netbird-custom/sock")
+      out = node.succeed("timeout 5 ssh -G node.netbird.cloud 2>/dev/null")
+      assert "proxycommand" not in out, f"block engaged without a daemon:\n{out}"
+
+    with subtest("the Match block does not capture later ssh_config directives"):
+      # `programs.ssh.extraConfig` is shared; an unterminated Match would silently scope
+      # whatever another module appends after it.
+      # `ssh_config` ends without a newline, so lead with one or the lines run together.
+      node.succeed("{ cat /etc/ssh/ssh_config; printf '\\nCompression yes\\n'; } >/tmp/after.conf")
+      node.succeed("ssh -G -F /tmp/after.conf nonmatching.example.org | grep -qx 'compression yes'")
   ''
   # The status used to turn into `NeedsLogin`, but recently started crashing instead.
   # leaving the snippets in here, in case some update goes back to the old behavior and can be tested again
