From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.lomiri-printing-app: init
Date: Mon, 05 Oct 2026 23:33:46 +0000
Message-ID: <570669.patch.45702accaec1@nixpkgs.nixlore.dev>
In-Reply-To: <570669@nixpkgs.nixlore.dev>
References: <570669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570669/commits/45702accaec14e42ea1e540830ab26f125d9ca54
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/lomiri-printing-app.nix           | 83 +++++++++++++++++++
 .../lomiri-printing-app/default.nix           |  2 +
 3 files changed, 86 insertions(+)
 create mode 100644 nixos/tests/lomiri-printing-app.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 31dad18555d5..d2c023f6e031 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1076,6 +1076,7 @@ in
   lomiri-gallery-app = discoverTests (import ./lomiri-gallery-app.nix);
   lomiri-mediaplayer-app = runTest ./lomiri-mediaplayer-app.nix;
   lomiri-music-app = runTest ./lomiri-music-app.nix;
+  lomiri-printing-app = runTest ./lomiri-printing-app.nix;
   lomiri-system-settings = runTest ./lomiri-system-settings.nix;
   lorri = runTest ./lorri/default.nix;
   luks = runTest ./luks.nix;
diff --git a/nixos/tests/lomiri-printing-app.nix b/nixos/tests/lomiri-printing-app.nix
new file mode 100644
index 000000000000..d0f27a42b808
--- /dev/null
+++ b/nixos/tests/lomiri-printing-app.nix
@@ -0,0 +1,83 @@
+{ pkgs, lib, ... }:
+{
+  name = "lomiri-printing-app-standalone";
+  meta.teams = [ lib.teams.lomiri ];
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      imports = [ ./common/x11.nix ];
+
+      services.xserver.enable = true;
+
+      environment = {
+        systemPackages = with pkgs.lomiri; [
+          suru-icon-theme
+          lomiri-printing-app
+        ];
+        variables = {
+          UITK_ICON_THEME = "suru";
+        };
+      };
+
+      i18n.supportedLocales = [ "all" ];
+
+      fonts.packages = with pkgs; [
+        # Intended font & helps with OCR
+        ubuntu-classic
+      ];
+    };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.wait_for_x()
+
+    with subtest("lomiri printing app"):
+        with subtest("printing app works"):
+            machine.succeed("lomiri-printing-app >&2 &")
+            machine.sleep(10)
+            machine.send_key("alt-f10")
+            machine.sleep(5)
+            machine.wait_for_text(r"(document|print|printing|PDF)")
+            machine.screenshot("lomiri-printing-app_open")
+
+        machine.succeed("pgrep -afx lomiri-printing-app >&2")
+        machine.succeed("pkill -efx lomiri-printing-app >&2")
+        machine.wait_until_fails("pgrep -afx lomiri-printing-app >&2")
+
+        with subtest("printing app localisation works"):
+            machine.succeed("env LANG=de_DE.UTF-8 lomiri-printing-app >&2 &")
+            machine.sleep(10)
+            machine.send_key("alt-f10")
+            machine.sleep(5)
+            machine.wait_for_text(r"(Dokument|Druck|drucken|Drucken)")
+            machine.screenshot("lomiri-printing-app_localised")
+
+    machine.succeed("pgrep -afx lomiri-printing-app >&2")
+    machine.succeed("pkill -efx lomiri-printing-app >&2")
+    machine.wait_until_fails("pgrep -afx lomiri-printing-app >&2")
+
+    with subtest("lomiri printqueue dialog"):
+        with subtest("print queue viewer works"):
+            machine.succeed("lomiri-printqueue-dialog >&2 &")
+            machine.sleep(10)
+            machine.send_key("alt-f10")
+            machine.sleep(5)
+            machine.wait_for_text("jobs")
+            machine.screenshot("lomiri-printqueue-dialog_open")
+
+        machine.succeed("pgrep -afx lomiri-printqueue-dialog >&2")
+        machine.succeed("pkill -efx lomiri-printqueue-dialog >&2")
+        machine.wait_until_fails("pgrep -afx lomiri-printqueue-dialog >&2")
+
+        with subtest("print queue viewer localisation works"):
+            # OCR struggles with finding the German compound word :)
+            machine.succeed("env LANG=it_IT.UTF-8 lomiri-printqueue-dialog >&2 &")
+            machine.sleep(10)
+            machine.send_key("alt-f10")
+            machine.sleep(5)
+            machine.wait_for_text("lavoro") # "(print) job"
+            machine.screenshot("lomiri-printqueue-dialog_localised")
+  '';
+}
diff --git a/pkgs/desktops/lomiri/applications/lomiri-printing-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-printing-app/default.nix
index 2ed85632eb2d..1e57af7d7f0c 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-printing-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-printing-app/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   fetchpatch,
   gitUpdater,
+  nixosTests,
   cmake,
   cmake-extras,
   intltool,
@@ -124,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
+    tests.vm = nixosTests.lomiri-printing-app;
     updateScript = gitUpdater { };
   };
 
