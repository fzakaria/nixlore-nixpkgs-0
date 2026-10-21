From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] blink-qt: 6.0.6 -> 7.1.3
Date: Wed, 21 Oct 2026 07:49:01 +0000
Message-ID: <576727.patch.25115c4aa90e@nixpkgs.nixlore.dev>
In-Reply-To: <576727@nixpkgs.nixlore.dev>
References: <576727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576727/commits/25115c4aa90efa956e700bdf18ebe4771f587dbb
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AGProjects/blink-qt/releases/tag/7.1.3
---
 .../bl/blink-qt/fix-none-account.patch        | 25 -------------
 pkgs/by-name/bl/blink-qt/package.nix          | 36 +++++++++++--------
 2 files changed, 22 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/bl/blink-qt/fix-none-account.patch

diff --git a/pkgs/by-name/bl/blink-qt/fix-none-account.patch b/pkgs/by-name/bl/blink-qt/fix-none-account.patch
deleted file mode 100644
index d766d24ea265..000000000000
--- a/pkgs/by-name/bl/blink-qt/fix-none-account.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 6e438d1ab9f9da5e55b0cc96ea81fbac1f1a871b Mon Sep 17 00:00:00 2001
-From: phanirithvij <phanirithvij2000@gmail.com>
-Date: Sun, 5 Jul 2026 19:40:36 +0530
-Subject: [PATCH] fix: handle None default_account on startup
-
----
- blink/mainwindow.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/blink/mainwindow.py b/blink/mainwindow.py
-index d0baa21..77c67e8 100644
---- a/blink/mainwindow.py
-+++ b/blink/mainwindow.py
-@@ -1109,7 +1109,7 @@ class MainWindow(base_class, ui_class):
- 
-     def _NH_SIPAccountManagerDidStart(self, notification):
-         account = notification.sender.default_account
--        if account is not BonjourAccount() and account.sms.enable_pgp and account.sms.private_key is not None and os.path.exists(account.sms.private_key.normalized):
-+        if account is not None and account is not BonjourAccount() and account.sms.enable_pgp and account.sms.private_key is not None and os.path.exists(account.sms.private_key.normalized):
-             self.export_pgp_key_action.setEnabled(True)
- 
-     def _NH_SIPAccountManagerDidRemoveAccount(self, notification):
--- 
-2.54.0
-
diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
index fdf7bfce63df..b51255566b16 100644
--- a/pkgs/by-name/bl/blink-qt/package.nix
+++ b/pkgs/by-name/bl/blink-qt/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   python3Packages,
   qt6Packages,
   libvncserver,
@@ -10,25 +9,20 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "blink-qt";
-  version = "6.0.6";
+  version = "7.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "blink-qt";
     tag = finalAttrs.version;
-    hash = "sha256-0hsuAYYp7KvfxErAcN4EX8G3goirGRmpijJfAMvbZJQ=";
+    hash = "sha256-cFfPSTCHhaZbf1Dy9nvWHd69P/pfZBjIKV1PcOSmQy4=";
   };
 
-  patches = [
-    # Remove once https://github.com/AGProjects/blink-qt/pull/7 is merged and tagged
-    ./fix-none-account.patch
-  ];
-
   nativeBuildInputs = [ qt6Packages.wrapQtAppsHook ];
 
   build-system = with python3Packages; [
-    cython
+    cython_3_2
     setuptools
   ];
 
@@ -47,7 +41,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       google-api-python-client
       lxml
       lxml-html-clean
-      msrplib
       python3-otr
       pgpy
       pyqt6
@@ -55,10 +48,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       python3-application
       python3-eventlib
       python3-gnutls
+      python3-msrplib
       python3-sipsimple
+      python3-xcaplib
       sqlobject
       standard-imghdr
-      xcaplib
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       numpy
@@ -72,14 +66,28 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "blink" ];
 
-  # no upstream tests exist
-  doCheck = false;
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # ModuleNotFoundError: No module named 'blink.conference'
+    "tests/test_pstn_normalize.py::ConferenceTests::test_conference_domains"
+
+    # AssertionError: Tuples differ: ('✓✓', 'displayed') != ('✔✔', 'displayed')
+    "tests/test_messagepane_format.py::DayTests::test_marks"
+
+    # FileNotFoundError: [Errno 2] No such file or directory:
+    # '/nix/store/<hash>-python3.14-pytest-9.1.1/lib/python3.14/site-packages/pytest/share/blink/session_info_panel.ui'
+    "tests/test_contact_repair.py::NameTests::test_echoed_names"
+    "tests/test_contact_repair.py::PlanTests::test_full_plan"
+  ];
 
   meta = {
     description = "Blink SIP Client";
     homepage = "https://icanblink.com";
     downloadPage = "https://github.com/agprojects/blink-qt";
-    changelog = "https://github.com/AGProjects/blink-qt/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/AGProjects/blink-qt/blob/${finalAttrs.src.rev}/debian/changelog";
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.ngi ];
     platforms = lib.platforms.unix;
