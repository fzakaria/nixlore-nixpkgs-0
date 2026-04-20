From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pywal16: begin refactor (needs more work)
Date: Mon, 20 Apr 2026 07:06:28 +0000
Message-ID: <511665.patch.ad19948a9a44@nixpkgs.nixlore.dev>
In-Reply-To: <511665@nixpkgs.nixlore.dev>
References: <511665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511665/commits/ad19948a9a44c51386060164bb6f0596aa130e09
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pywal16/wip-refactor.nix      | 25 +++++++++++++++++++
 .../python-modules/pywal16/default.nix        | 18 +++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/py/pywal16/wip-refactor.nix

diff --git a/pkgs/by-name/py/pywal16/wip-refactor.nix b/pkgs/by-name/py/pywal16/wip-refactor.nix
new file mode 100644
index 000000000000..06e47f067f0e
--- /dev/null
+++ b/pkgs/by-name/py/pywal16/wip-refactor.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  python3,
+}:
+
+python3.pkgs.toPythonApplication python3.pkgs.pywal16
+
+python3.pkgs.buildPythonPackage (finalAttrs: {
+
+  optional-dependencies = with python3.pkgs; {
+    colorthief = [ colorthief ];
+    colorz = [ colorz ];
+    fast-colorthief = [ fast-colorthief ];
+    haishoku = [ haishoku ];
+    modern_colorthief = [ modern-colorthief ];
+    all = [
+      colorthief
+      colorz
+      fast-colorthief
+      haishoku
+      modern-colorthief
+    ];
+  };
+
+})
diff --git a/pkgs/development/python-modules/pywal16/default.nix b/pkgs/development/python-modules/pywal16/default.nix
index 2dd067a4eb11..2e7a35a59db0 100644
--- a/pkgs/development/python-modules/pywal16/default.nix
+++ b/pkgs/development/python-modules/pywal16/default.nix
@@ -3,10 +3,17 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+
   imagemagick,
   feh,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
+
+  withColorthief ? false,
+  withColorz ? false,
+  withFastColorthief ? false,
+  withHaishoku ? false,
+  withModernColorthief ? false,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -23,6 +30,13 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  dependencies =
+    lib.optionals withColorthief optional-dependencies.colorthief
+    ++ lib.optionals withColorz optional-dependencies.colorz
+    ++ lib.optionals withFastColorthief optional-dependencies.fast-colorthief
+    ++ lib.optionals withHaishoku optional-dependencies.haishoku
+    ++ lib.optionals withModernColorthief optional-dependencies.modern_colorthief;
+
   nativeCheckInputs = [
     feh
     imagemagick
@@ -30,6 +44,10 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  postInstall = ''
+    installManPage data/man/man1/wal.1
+  '';
+
   meta = {
     description = "Generate and change colorschemes on the fly. A 'wal' rewrite in Python 3";
     mainProgram = "wal";
