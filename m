From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] pywal16: allow build with backends
Date: Mon, 22 Dec 2025 03:01:08 +0000
Message-ID: <473151.patch.789606f7b73d@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/789606f7b73d259f989a84cc638b96e7f8ca802d
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1c8fe74ed07094407b8f0b0cd24561eb93a395c)
---
 pkgs/by-name/py/pywal16/package.nix | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
index 0dc83e2f706f..6937049b0cac 100644
--- a/pkgs/by-name/py/pywal16/package.nix
+++ b/pkgs/by-name/py/pywal16/package.nix
@@ -2,9 +2,17 @@
   lib,
   python3,
   fetchFromGitHub,
-  imagemagick,
   installShellFiles,
   nix-update-script,
+
+  imagemagick,
+  colorz,
+
+  withColorthief ? false,
+  withColorz ? false,
+  withFastColorthief ? false,
+  withHaishoku ? false,
+  withModernColorthief ? false,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -23,12 +31,21 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  dependencies =
+    lib.optionals withColorthief optional-dependencies.colorthief
+    ++ lib.optionals withColorz optional-dependencies.colorz
+    ++ lib.optionals withFastColorthief optional-dependencies.fast-colorthief
+    ++ lib.optionals withHaishoku optional-dependencies.haishoku
+    ++ lib.optionals withModernColorthief optional-dependencies.modern_colorthief;
+
   nativeCheckInputs = [
     python3.pkgs.pytestCheckHook
     imagemagick
   ];
 
-  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ imagemagick ]}" ];
+  makeWrapperArgs = [
+    "--prefix PATH : ${lib.makeBinPath ([ imagemagick ] ++ lib.optional withColorz colorz)}"
+  ];
 
   postInstall = ''
     installManPage data/man/man1/wal.1
@@ -45,11 +62,13 @@ python3.pkgs.buildPythonApplication rec {
     colorz = [ colorz ];
     fast-colorthief = [ fast-colorthief ];
     haishoku = [ haishoku ];
+    modern_colorthief = [ modern-colorthief ];
     all = [
       colorthief
       colorz
-      ast-colorthief
+      fast-colorthief
       haishoku
+      modern-colorthief
     ];
   };
 
