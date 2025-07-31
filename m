From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hyphanet: rename from freenet
Date: Thu, 31 Jul 2025 14:05:29 +0000
Message-ID: <429858.patch.da5662b7d03b@nixpkgs.nixlore.dev>
In-Reply-To: <429858@nixpkgs.nixlore.dev>
References: <429858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429858/commits/da5662b7d03b7f95c1c75fa6b2b9a64ca26fa783
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md          |  3 +
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/services/networking/freenet.nix | 51 -----------------
 .../modules/services/networking/hyphanet.nix  | 55 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/freenet.nix                       | 21 -------
 nixos/tests/hyphanet.nix                      | 21 +++++++
 7 files changed, 81 insertions(+), 74 deletions(-)
 delete mode 100644 nixos/modules/services/networking/freenet.nix
 create mode 100644 nixos/modules/services/networking/hyphanet.nix
 delete mode 100644 nixos/tests/freenet.nix
 create mode 100644 nixos/tests/hyphanet.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index c68c7add952d..72e89e8ab99a 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -288,6 +288,9 @@ gnuradioMinimal.override {
 }
 ```
 
+- The `services.freenet` module has been renamed to `services.hyphanet`.
+  For more information, [see the project's website](https://www.hyphanet.org/freenet-renamed-to-hyphanet.html).
+
 ## Nixpkgs Library {#sec-nixpkgs-release-26.05-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df81fa95aca2..793fc28b17c0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1197,7 +1197,6 @@
   ./services/networking/firezone/relay.nix
   ./services/networking/firezone/server.nix
   ./services/networking/flannel.nix
-  ./services/networking/freenet.nix
   ./services/networking/freeradius.nix
   ./services/networking/frp.nix
   ./services/networking/frr.nix
@@ -1225,6 +1224,7 @@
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
index 000000000000..5c091d987236
--- /dev/null
+++ b/nixos/modules/services/networking/hyphanet.nix
@@ -0,0 +1,55 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.hyphanet;
+  varDir = "/var/lib/freenet";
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
+  config = lib.mkIf cfg.enable {
+    systemd.services.hyphanet = {
+      description = "Hyphanet daemon";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = lib.getExe pkgs.hyphanet;
+        User = "freenet";
+        UMask = "0007";
+        WorkingDirectory = varDir;
+        Nice = cfg.nice;
+      };
+    };
+
+    users.users.freenet = {
+      group = "freenet";
+      description = "Hyphanet daemon user";
+      home = varDir;
+      createHome = true;
+      uid = config.ids.uids.freenet;
+    };
+
+    users.groups.freenet.gid = config.ids.gids.freenet;
+  };
+
+  imports = [
+    (lib.mkRenamedOptionModule [ "services" "freenet" ] [ "services" "hyphanet" ])
+  ];
+
+  meta.maintainers = with lib.maintainers; [ nagy ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f87c443884c9..0490da51ca35 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -601,7 +601,6 @@ in
     inherit runTest;
     forgejoPackage = pkgs.forgejo-lts;
   };
-  freenet = runTest ./freenet.nix;
   freeswitch = runTest ./freeswitch.nix;
   freetube = discoverTests (import ./freetube.nix);
   freshrss = import ./freshrss { inherit runTest; };
@@ -744,6 +743,7 @@ in
   hound = runTest ./hound.nix;
   hub = runTest ./git/hub.nix;
   hydra = runTest ./hydra;
+  hyphanet = runTest ./hyphanet.nix;
   i18n = runTest ./i18n.nix;
   i3wm = runTest ./i3wm.nix;
   icecast = runTest ./icecast.nix;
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
