From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/freecad: init
Date: Tue, 10 Nov 2026 16:04:49 +0000
Message-ID: <586208.patch.d4f7c9d631c4@nixpkgs.nixlore.dev>
In-Reply-To: <586208@nixpkgs.nixlore.dev>
References: <586208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586208/commits/d4f7c9d631c4b2d475a744fba85c4145ef578276
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a NixOS test to ensure FreeCAD rendering works as expected.
---
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/freecad.nix                   | 45 +++++++++++++++++++++++
 pkgs/by-name/fr/freecad/tests/default.nix |  2 +
 3 files changed, 48 insertions(+)
 create mode 100644 nixos/tests/freecad.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76a371534799..7b08ac1e80f3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -713,6 +713,7 @@ in
     inherit runTest;
     forgejoPackage = pkgsLinux.forgejo-lts;
   };
+  freecad = runTest ./freecad.nix;
   freescout = import ./freescout {
     inherit runTest;
   };
diff --git a/nixos/tests/freecad.nix b/nixos/tests/freecad.nix
new file mode 100644
index 000000000000..8546f0ac0cac
--- /dev/null
+++ b/nixos/tests/freecad.nix
@@ -0,0 +1,45 @@
+{ pkgs, lib, ... }:
+{
+  name = "freecad";
+
+  meta = {
+    maintainers = with lib.maintainers; [ tmarkus ];
+  };
+
+  nodes.machine = {
+    imports = [
+      ./common/user-account.nix
+      ./common/x11.nix
+    ];
+
+    test-support.displayManager.auto.user = "alice";
+
+    environment.systemPackages = [ pkgs.freecad ];
+
+    fonts.packages = [ pkgs.dejavu_fonts ];
+  };
+
+  enableOCR = true;
+
+  testScript =
+    { ... }:
+    let
+      runFreecad = args: ''machine.succeed("su - alice -c 'FreeCAD ${args}' >&2");'';
+      runFreecadBg = args: ''machine.succeed("su - alice -c 'FreeCAD ${args}' >&2 &");'';
+    in
+    ''
+      machine.start()
+      machine.wait_for_x()
+
+      # there are more available tests, we run just a subset to reduce test runtime
+      ${runFreecad "--run-test BaseTests"}
+      ${runFreecad "--run-test MeshTestsApp"}
+      ${runFreecad "--run-test TestPartDesignApp"}
+      ${runFreecad "--run-test TestPartDesignGui"}
+
+      ${runFreecadBg (lib.escapeShellArg "${pkgs.freecad}/share/examples/PartDesignExample.FCStd")}
+      machine.wait_for_text("Welcome to FreeCAD")
+      machine.screenshot("freecad_part_design_example")
+      machine.succeed("pkill FreeCAD")
+    '';
+}
diff --git a/pkgs/by-name/fr/freecad/tests/default.nix b/pkgs/by-name/fr/freecad/tests/default.nix
index 26fa5db07640..24b89dec5112 100644
--- a/pkgs/by-name/fr/freecad/tests/default.nix
+++ b/pkgs/by-name/fr/freecad/tests/default.nix
@@ -1,7 +1,9 @@
 {
   callPackage,
+  nixosTests,
 }:
 {
   python-path = callPackage ./python-path.nix { };
   modules = callPackage ./modules.nix { };
+  nixos = nixosTests.freecad;
 }
