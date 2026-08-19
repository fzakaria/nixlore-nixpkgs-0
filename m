From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hyphanet: rename from freenet
Date: Wed, 19 Aug 2026 22:18:05 +0000
Message-ID: <554495.patch.ed67a1e3aaaa@nixpkgs.nixlore.dev>
In-Reply-To: <554495@nixpkgs.nixlore.dev>
References: <554495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554495/commits/ed67a1e3aaaa0a03b7e8a3dcf56dcab7ecc518fa
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renames the `services.freenet` module to `services.hyphanet`. The
`freenet` user, group and data directory are renamed to `hyphanet`
starting with 26.11. The uid and gid are now dynamically allocated with
systemd-sysusers.
---
 doc/release-notes/rl-2611.section.md          |  4 ++
 nixos/modules/misc/ids.nix                    |  4 +-
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/services/networking/freenet.nix | 51 -----------------
 .../modules/services/networking/hyphanet.nix  | 56 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/freenet.nix                       | 21 -------
 nixos/tests/hyphanet.nix                      | 21 +++++++
 pkgs/top-level/aliases.nix                    |  2 +-
 9 files changed, 86 insertions(+), 77 deletions(-)
 delete mode 100644 nixos/modules/services/networking/freenet.nix
 create mode 100644 nixos/modules/services/networking/hyphanet.nix
 delete mode 100644 nixos/tests/freenet.nix
 create mode 100644 nixos/tests/hyphanet.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 3098d694bb6b..96c37faa764c 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -172,6 +172,10 @@
 
 - netbox plugins have been moved from the python3Packages to the netboxPlugins package set.
 
+- The `services.freenet` module has been renamed to `services.hyphanet`.
+  For more information, [see the project's website](https://www.hyphanet.org/freenet-renamed-to-hyphanet.html).
+  The `freenet` user, group and `/var/lib/freenet` data directory are renamed to `hyphanet` on systems with `system.stateVersion` at `26.11` or newer.
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index a80947a02063..d216d7ad8e6d 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -124,7 +124,7 @@ in
       datadog = 76;
       lighttpd = 77;
       lightdm = 78;
-      freenet = 79;
+      # hyphanet = 79; # was freenet; dynamically allocated as of 2026-09-02
       ircd = 80;
       bacula = 81;
       #almir = 82; # removed 2018-03-25, the almir package was removed in 30291227f2411abaca097773eedb49b8f259e297 during 2017-08
@@ -466,7 +466,7 @@ in
       datadog = 76;
       lighttpd = 77;
       lightdm = 78;
-      freenet = 79;
+      # hyphanet = 79; # was freenet; dynamically allocated as of 2026-09-02
       ircd = 80;
       bacula = 81;
       #almir = 82; # removed 2018-03-25, the almir package was removed in 30291227f2411abaca097773eedb49b8f259e297 during 2017-08
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6ac0a1b5d255..d42b8e17e88a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1242,7 +1242,6 @@
   ./services/networking/firezone/relay.nix
   ./services/networking/firezone/server.nix
   ./services/networking/flannel.nix
-  ./services/networking/freenet.nix
   ./services/networking/freeradius.nix
   ./services/networking/frp.nix
   ./services/networking/frr.nix
@@ -1271,6 +1270,7 @@
   ./services/networking/htpdate.nix
   ./services/networking/https-dns-proxy.nix
   ./services/networking/hylafax/default.nix
+  ./services/networking/hyphanet.nix
   ./services/networking/i2p.nix
   ./services/networking/i2pd.nix
   ./services/networking/icecream/daemon.nix
diff --git a/nixos/modules/services/networking/freenet.nix b/nixos/modules/services/networking/freenet.nix
deleted file mode 100644
index c95eb5d271af..000000000000
--- a/nixos/modules/services/networking/freenet.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.services.freenet;
-  varDir = "/var/lib/freenet";
-in
-{
-  options = {
-    services.freenet = {
-      enable = lib.mkEnableOption "Freenet daemon";
-
-      nice = lib.mkOption {
-        type = lib.types.ints.between (-20) 19;
-        default = 10;
-        description = "Set the nice level for the Freenet daemon";
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.services.freenet = {
-      description = "Freenet daemon";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        ExecStart = lib.getExe pkgs.freenet;
-        User = "freenet";
-        UMask = "0007";
-        WorkingDirectory = varDir;
-        Nice = cfg.nice;
-      };
-    };
-
-    users.users.freenet = {
-      group = "freenet";
-      description = "Freenet daemon user";
-      home = varDir;
-      createHome = true;
-      uid = config.ids.uids.freenet;
-    };
-
-    users.groups.freenet.gid = config.ids.gids.freenet;
-  };
-
-  meta.maintainers = with lib.maintainers; [ nagy ];
-}
diff --git a/nixos/modules/services/networking/hyphanet.nix b/nixos/modules/services/networking/hyphanet.nix
new file mode 100644
index 000000000000..5ba93439c1a1
--- /dev/null
+++ b/nixos/modules/services/networking/hyphanet.nix
@@ -0,0 +1,56 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.hyphanet;
+  useNewNames = lib.versionAtLeast config.system.stateVersion "26.11";
+  userName = if useNewNames then "hyphanet" else "freenet";
+  varDir = "/var/lib/${userName}";
+in
+{
+  options = {
+    services.hyphanet = {
+      enable = lib.mkEnableOption "Hyphanet daemon";
+
+      nice = lib.mkOption {
+        type = lib.types.ints.between (-20) 19;
+        default = 10;
+        description = "Set the nice level for the Hyphanet daemon";
+      };
+    };
+  };
+
+  imports = [
+    (lib.mkRenamedOptionModule [ "services" "freenet" ] [ "services" "hyphanet" ])
+  ];
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.hyphanet = {
+      description = "Hyphanet daemon";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = lib.getExe pkgs.hyphanet;
+        User = userName;
+        UMask = "0007";
+        WorkingDirectory = varDir;
+        Nice = cfg.nice;
+      };
+    };
+
+    users.users.${userName} = {
+      group = userName;
+      description = "Hyphanet daemon user";
+      home = varDir;
+      createHome = true;
+    };
+
+    users.groups.${userName} = { };
+  };
+
+  meta.maintainers = with lib.maintainers; [ nagy ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4839cb6ec95c..d0dfd50e23ee 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -657,7 +657,6 @@ in
     inherit runTest;
     forgejoPackage = pkgs.forgejo-lts;
   };
-  freenet = runTest ./freenet.nix;
   freescout = import ./freescout {
     inherit runTest;
   };
@@ -825,6 +824,7 @@ in
   hound = runTest ./hound.nix;
   hub = runTest ./git/hub.nix;
   hydra = runTest ./hydra;
+  hyphanet = runTest ./hyphanet.nix;
   i18n = runTest ./i18n.nix;
   i2pd = runTest ./i2pd.nix;
   i3wm = runTest ./i3wm.nix;
diff --git a/nixos/tests/freenet.nix b/nixos/tests/freenet.nix
deleted file mode 100644
index d57b55401267..000000000000
--- a/nixos/tests/freenet.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, ... }:
-
-{
-  name = "freenet";
-  meta = {
-    maintainers = with lib.maintainers; [ nagy ];
-  };
-
-  nodes = {
-    machine = {
-      services.freenet.enable = true;
-    };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("freenet.service")
-    machine.wait_for_open_port(8888)
-    machine.wait_until_succeeds("curl -sfL http://localhost:8888/ | grep Freenet")
-    machine.succeed("systemctl stop freenet")
-  '';
-}
diff --git a/nixos/tests/hyphanet.nix b/nixos/tests/hyphanet.nix
new file mode 100644
index 000000000000..a61b82bbf168
--- /dev/null
+++ b/nixos/tests/hyphanet.nix
@@ -0,0 +1,21 @@
+{ lib, ... }:
+
+{
+  name = "hyphanet";
+  meta = {
+    maintainers = with lib.maintainers; [ nagy ];
+  };
+
+  nodes = {
+    machine = {
+      services.hyphanet.enable = true;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("hyphanet.service")
+    machine.wait_for_open_port(8888)
+    machine.wait_until_succeeds("curl -sfL http://localhost:8888/ | grep Freenet")
+    machine.succeed("systemctl stop hyphanet")
+  '';
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b3c0a6821bd8..b808d47cd3e4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -914,7 +914,7 @@ mapAliases {
   freecad-qt6 = freecad; # Added 2025-06-14
   freecad-wayland = freecad; # Added 2025-06-14
   freeimage = throw "freeimage was removed due to numerous vulnerabilities"; # Added 2025-10-23
-  freenet = lib.warnOnInstantiate "freenet has been renamed to hyphanet" hyphanet; # Added 2026-08-19
+  freenet = warnAlias "freenet has been renamed to hyphanet" hyphanet; # Added 2026-08-19
   freerdp3 = throw "'freerdp3' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
   freerdpUnstable = throw "'freerdpUnstable' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
   frozen-bubble = throw "'frozen-bubble' has been removed because it is broken and unmaintained"; # Added 2026-05-17
