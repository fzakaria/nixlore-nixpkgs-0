From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] timetagger.services.default: init
Date: Fri, 17 Apr 2026 11:29:10 +0000
Message-ID: <510860.patch.9f01c0162c2e@nixpkgs.nixlore.dev>
In-Reply-To: <510860@nixpkgs.nixlore.dev>
References: <510860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510860/commits/9f01c0162c2e8b8a3093390f1a4b296b45b5c582
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../misc/documentation/modular-services.nix   |  1 +
 pkgs/by-name/ti/timetagger/package.nix        | 17 +++++--
 pkgs/by-name/ti/timetagger/service.nix        | 48 +++++++++++++++++++
 pkgs/by-name/ti/timetagger/tests.nix          | 35 ++++++++++++++
 4 files changed, 98 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ti/timetagger/service.nix
 create mode 100644 pkgs/by-name/ti/timetagger/tests.nix

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 639e11ab6292..8a2013f65afc 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -28,6 +28,7 @@ let
       "<imports = [ pkgs.ktls-utils.services.default ]>" = fakeSubmodule pkgs.ktls-utils.services.default;
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
       "<imports = [ pkgs.snid.services.default ]>" = fakeSubmodule pkgs.snid.services.default;
+      "<imports = [ pkgs.timetagger.services.default ]>" = fakeSubmodule pkgs.timetagger.services.default;
       "<imports = [ pkgs.trailbase.services.default ]>" = fakeSubmodule pkgs.trailbase.services.default;
     };
   };
diff --git a/pkgs/by-name/ti/timetagger/package.nix b/pkgs/by-name/ti/timetagger/package.nix
index 57dd46dd6fea..de3198db0159 100644
--- a/pkgs/by-name/ti/timetagger/package.nix
+++ b/pkgs/by-name/ti/timetagger/package.nix
@@ -1,5 +1,7 @@
 {
+  lib,
   python3,
+  callPackage,
 
   addr ? "127.0.0.1",
   port ? 8082,
@@ -11,7 +13,7 @@
 # timetagger.
 #
 
-python3.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   inherit (python3.pkgs.timetagger)
     pname
     version
@@ -30,6 +32,15 @@ python3.pkgs.buildPythonApplication {
     cat timetagger/__main__.py >> $out/bin/timetagger
     chmod +x $out/bin/timetagger
     wrapProgram $out/bin/timetagger \
-      --set TIMETAGGER_BIND "${addr}:${toString port}"
+      --set TIMETAGGER_BIND "${finalAttrs.passthru.addr}:${toString finalAttrs.passthru.port}"
   '';
-}
+
+  passthru = (python3.pkgs.timetagger.passthru or { }) // {
+    services.default = {
+      # NOTE: can't use `override` on finalAttrs.finalPackage
+      imports = [ (lib.modules.importApply ./service.nix { timetagger = finalAttrs.finalPackage; }) ];
+    };
+    tests = callPackage ./tests.nix { };
+    inherit port addr;
+  };
+})
diff --git a/pkgs/by-name/ti/timetagger/service.nix b/pkgs/by-name/ti/timetagger/service.nix
new file mode 100644
index 000000000000..6f4e9b70df1d
--- /dev/null
+++ b/pkgs/by-name/ti/timetagger/service.nix
@@ -0,0 +1,48 @@
+# Non-module dependencies (`importApply`)
+{ timetagger }:
+
+{
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.timetagger;
+in
+{
+  _class = "service";
+  options.timetagger = {
+    package = lib.mkOption {
+      type = lib.types.package;
+      description = "The timetagger package that provided this module.";
+    };
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8082;
+      description = "Which port this service should listen on.";
+    };
+    addr = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "Which addr this service should run on.";
+    };
+    # Because of the way timetagger derivation is written this is how to override it
+    finalPackage = lib.mkOption {
+      type = lib.types.package;
+      default = timetagger.overrideAttrs (prev: {
+        passthru = (prev.passthru or { }) // {
+          inherit (cfg) port addr;
+        };
+      });
+      defaultText = "package overriden with port and addr";
+      description = "Final package constructed from `options.timetagger.package`";
+    };
+  };
+  config = {
+    process.argv = [
+      (lib.getExe cfg.package)
+    ];
+    timetagger.package = lib.mkDefault cfg.finalPackage;
+  };
+  meta.maintainers = (cfg.package.meta.maintainers or [ ]);
+}
diff --git a/pkgs/by-name/ti/timetagger/tests.nix b/pkgs/by-name/ti/timetagger/tests.nix
new file mode 100644
index 000000000000..fdca7e889294
--- /dev/null
+++ b/pkgs/by-name/ti/timetagger/tests.nix
@@ -0,0 +1,35 @@
+{
+  pkgs,
+}:
+{
+  timetagger = pkgs.testers.runNixOSTest {
+    _class = "nixosTest";
+    name = "timetagger-modular";
+    nodes.machine =
+      { pkgs, lib, ... }:
+      {
+        system.services.timetagger-plain = pkgs.timetagger.services.default;
+        system.services.timetagger-custom = {
+          imports = [ pkgs.timetagger.services.default ];
+          timetagger.package = pkgs.timetagger.override { port = 8083; };
+        };
+        system.services.timetagger-port = {
+          imports = [ pkgs.timetagger.services.default ];
+          timetagger.port = 8084;
+        };
+        environment.systemPackages = [ pkgs.curl ];
+      };
+    testScript = ''
+      machine.wait_for_unit("default.target")
+      machine.wait_for_unit("timetagger-plain.service")
+      machine.wait_for_unit("timetagger-custom.service")
+      machine.wait_for_unit("timetagger-port.service")
+      machine.wait_for_open_port(8082)
+      machine.wait_for_open_port(8083)
+      machine.wait_for_open_port(8084)
+      machine.succeed("curl -fsL http://localhost:8082 | grep -q 'TimeTagger'")
+      machine.succeed("curl -fsL http://localhost:8083 | grep -q 'TimeTagger'")
+      machine.succeed("curl -fsL http://localhost:8084 | grep -q 'TimeTagger'")
+    '';
+  };
+}
