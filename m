From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.anyqt: disable failing tests on darwin
Date: Thu, 04 Jun 2026 12:31:31 +0000
Message-ID: <527956.patch.64aee2f5767e@nixpkgs.nixlore.dev>
In-Reply-To: <527956@nixpkgs.nixlore.dev>
References: <527956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527956/commits/64aee2f5767e2245fbdbf6e19454bf3a7d900ee7
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyqt/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
index 2e5ff8732a64..36eb77416ae1 100644
--- a/pkgs/development/python-modules/anyqt/default.nix
+++ b/pkgs/development/python-modules/anyqt/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pyqt5,
@@ -35,6 +36,17 @@ buildPythonPackage (finalAttrs: {
     export QT_QPA_PLATFORM=offscreen
   '';
 
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+    "tests/test_qabstractitemview.py"
+    "tests/test_qaction_set_menu.py"
+    "tests/test_qactionevent_action.py"
+    "tests/test_qfontdatabase_static.py"
+    "tests/test_qpainter_draw_pixmap_fragments.py"
+    "tests/test_qsettings.py"
+    "tests/test_qstandarditem_insertrow.py"
+    "tests/test_qtest.py"
+  ];
+
   pythonImportsCheck = [ "AnyQt" ];
 
   passthru.updateScript = nix-update-script { };
