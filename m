From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/jolt: init at 0.8.29
Date: Tue, 17 Nov 2026 02:22:52 +0000
Message-ID: <589285.patch.90b62897e9ed@nixpkgs.nixlore.dev>
In-Reply-To: <589285@nixpkgs.nixlore.dev>
References: <589285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589285/commits/90b62897e9ed1088eae70c18e7edecb3543b4955
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix   |  1 +
 nixos/modules/programs/jolt.nix | 44 +++++++++++++++++++++++++++++++++
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/jolt.nix            | 22 +++++++++++++++++
 4 files changed, 68 insertions(+)
 create mode 100644 nixos/modules/programs/jolt.nix
 create mode 100644 nixos/tests/jolt.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 69be155851b4..455fbdf150c3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -258,6 +258,7 @@
   ./programs/iotop.nix
   ./programs/jai-jail.nix
   ./programs/java.nix
+  ./programs/jolt.nix
   ./programs/joycond-cemuhook.nix
   ./programs/k3b.nix
   ./programs/k40-whisperer.nix
diff --git a/nixos/modules/programs/jolt.nix b/nixos/modules/programs/jolt.nix
new file mode 100644
index 000000000000..1a45af3fed94
--- /dev/null
+++ b/nixos/modules/programs/jolt.nix
@@ -0,0 +1,44 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.jolt;
+in
+{
+  options.programs.jolt = {
+    enable = lib.mkEnableOption "Jolt, a Clojure implementation on Chez Scheme";
+
+    package = lib.mkPackageOption pkgs "jolt" { };
+
+    extraPackages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      description = ''
+        Additional packages to include alongside Jolt in the system environment.
+      '';
+    };
+
+    chezPackage = lib.mkOption {
+      type = lib.types.nullOr lib.types.package;
+      default = null;
+      example = lib.literalExpression "pkgs.chez";
+      description = ''
+        Optional custom Chez Scheme package to set in {env}`JOLT_CHEZ`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ] ++ cfg.extraPackages;
+
+    environment.variables = lib.mkIf (cfg.chezPackage != null) {
+      JOLT_CHEZ = lib.getExe' cfg.chezPackage "scheme";
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ crimeminister ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f5007208006c..deb1bcd9a8be 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -933,6 +933,7 @@ in
   jibri = runTest ./jibri.nix;
   jirafeau = runTest ./jirafeau.nix;
   jitsi-meet = runTest ./jitsi-meet.nix;
+  jolt = runTest ./jolt.nix;
   jool = import ./jool.nix {
     pkgs = pkgsLinux;
     inherit runTest;
diff --git a/nixos/tests/jolt.nix b/nixos/tests/jolt.nix
new file mode 100644
index 000000000000..238990f3c4b9
--- /dev/null
+++ b/nixos/tests/jolt.nix
@@ -0,0 +1,22 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "jolt";
+  meta.maintainers = with lib.maintainers; [ crimeminister ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      programs.jolt = {
+        enable = true;
+        chezPackage = pkgs.chez;
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("jolt --version | grep -q '${pkgs.jolt.version}'")
+    machine.succeed("test -x \"$JOLT_CHEZ\"")
+  '';
+}
