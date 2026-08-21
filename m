From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP
Date: Fri, 21 Aug 2026 16:55:30 +0000
Message-ID: <555141.patch.9bb7af179673@nixpkgs.nixlore.dev>
In-Reply-To: <555141@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141/commits/9bb7af17967341f21da41cf403cae4ff8ace4534
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* WIP

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>

* WIP

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>

* WIP

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>

---------

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/all-tests.nix            |  2 +-
 nixos/tests/opengist-modular.nix     | 24 ++++++++++++++++++++++++
 nixos/tests/opengist.nix             | 24 ------------------------
 pkgs/by-name/op/opengist/package.nix |  6 +++---
 pkgs/by-name/op/opengist/service.nix | 24 ++++++++++++------------
 5 files changed, 40 insertions(+), 40 deletions(-)
 create mode 100644 nixos/tests/opengist-modular.nix
 delete mode 100644 nixos/tests/opengist.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7d306620de77..fcfe2a6f1247 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1294,7 +1294,7 @@ in
   openarena = runTest ./openarena.nix;
   openbao = runTest ./openbao.nix;
   opencloud = runTest ./opencloud.nix;
-  opengist = runTest ./opengist.nix;
+  opengist-modular = runTest ./opengist-modular.nix;
   openldap = runTest ./openldap.nix;
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
diff --git a/nixos/tests/opengist-modular.nix b/nixos/tests/opengist-modular.nix
new file mode 100644
index 000000000000..6eab4eae9618
--- /dev/null
+++ b/nixos/tests/opengist-modular.nix
@@ -0,0 +1,24 @@
+{ lib, ... }:
+{
+  _class = "nixosTest";
+  name = "opengist-modular";
+  meta.maintainers = with lib.maintainers; [ tomasrivera ];
+
+  nodes.machine = { pkgs, ... }: {
+    system.services.opengist = {
+      imports = [ pkgs.opengist.services.default ];
+      opengist.settings = {
+        opengist-home = "/tmp/test";
+      };
+    };
+  };
+
+  # Opengist already tests the internals during the checkPhase. Checking them here would be redundant. See https://github.com/thomiceli/opengist/blob/master/internal/web/test/api.go and https://github.com/thomiceli/opengist/blob/master/internal/web/test/server.go for more information.
+
+  testScript = ''
+    machine.wait_for_unit("opengist.service")
+    print(machine.execute("systemctl status opengist"))
+    print(machine.execute("journalctl -u opengist -n 100 --no-pager"))
+    machine.wait_until_succeeds("curl -s http://localhost:6157", timeout=60)
+  '';
+}
diff --git a/nixos/tests/opengist.nix b/nixos/tests/opengist.nix
deleted file mode 100644
index 77ffc87cc4fc..000000000000
--- a/nixos/tests/opengist.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, ... }:
-{
-  _class = "nixosTest";
-  name = "opengist";
-  meta.maintainers = with lib.maintainers; [ tomasrivera ];
-
-  nodes.machine = { pkgs, ... }: {
-    system.services."opengist" = {
-      imports = [ pkgs.opengist.services.default ];
-      settings = {
-        opengist-home = "/tmp/test";
-      };
-    };
-  };
-
-  # Opengist already tests the internals during the checkPhase. Checking them here would be redundant. See https://github.com/thomiceli/opengist/blob/master/internal/web/test/api.go and https://github.com/thomiceli/opengist/blob/master/internal/web/test/server.go for more information.
-
-  testScript = ''
-    machine.wait_for_unit("opengist.service")
-    print(machine.execute("systemctl status opengist"))
-    print(machine.execute("journalctl -u opengist -n 100 --no-pager"))
-    machine.wait_until_succeeds("curl -s http://localhost:6157", timeout=60)
-  '';
-}
diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index 95ccb4deee78..df398f57a1fd 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -10,7 +10,7 @@
   writableTmpDirAsHomeHook,
   makeWrapper,
   nixosTests,
-  pkgs,
+  formats,
 }:
 
 buildGoModule (finalAttrs: {
@@ -88,10 +88,10 @@ buildGoModule (finalAttrs: {
   passthru = {
     inherit (finalAttrs) frontend;
     updateScript = ./update.sh;
-    tests = nixosTests.opengist;
+    tests = nixosTests.opengist-modular;
     services.default = {
       imports = [
-        (lib.modules.importApply ./service.nix { inherit pkgs; })
+        (lib.modules.importApply ./service.nix { inherit formats; })
       ];
       opengist.package = lib.mkDefault finalAttrs.finalPackage;
     };
diff --git a/pkgs/by-name/op/opengist/service.nix b/pkgs/by-name/op/opengist/service.nix
index 5bbbd390ad48..c9fd3659302c 100644
--- a/pkgs/by-name/op/opengist/service.nix
+++ b/pkgs/by-name/op/opengist/service.nix
@@ -1,5 +1,5 @@
 # Non-module dependencies (`importApply`)
-{ pkgs }:
+{ formats }:
 
 # Service module
 {
@@ -8,8 +8,8 @@
   ...
 }:
 let
-  cfg = config.services.opengist;
-  settingsFormat = pkgs.formats.yaml { };
+  cfg = config.opengist;
+  settingsFormat = formats.yaml { };
   settingsFile = settingsFormat.generate "opengist-settings" cfg.settings;
 
   inherit (lib)
@@ -17,21 +17,21 @@ let
     mkIf
     mkOption
     mkPackageOption
-    ;
-  inherit (lib.types)
-    nullOr
-    path
-    submodule
+    types
     ;
 in
 {
   _class = "service";
   options = {
     opengist = {
-      package = mkPackageOption pkgs "opengist" { };
+      package = mkOption {
+        description = "Package to use for opengist";
+        defaultText = "The opengist package that provided this module.";
+        type = types.package;
+      };
 
       environmentFile = mkOption {
-        type = nullOr path;
+        type = types.nullOr types.path;
         default = null;
         description = ''
           File to load as environment file.
@@ -41,7 +41,7 @@ in
       };
 
       settings = mkOption {
-        type = submodule {
+        type = types.submodule {
           freeformType = settingsFormat.type;
           options = {
           };
@@ -57,7 +57,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = {
     systemd.services.opengist = {
       description = "Self-hosted pastebin powered by Git";
       after = [ "network-online.target" ];
