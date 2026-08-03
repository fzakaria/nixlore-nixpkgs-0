From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] meson: use writableTmpDirAsHomeHook
Date: Mon, 03 Aug 2026 00:20:44 +0000
Message-ID: <548621.patch.57c2cd9c5f09@nixpkgs.nixlore.dev>
In-Reply-To: <548621@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621/commits/57c2cd9c5f0922d002af6bdbf35361aa91fa751c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 9b1cb25b2008..96b199f209b5 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -10,6 +10,7 @@
   pkg-config,
   python3,
   replaceVars,
+  writableTmpDirAsHomeHook,
   writeShellScriptBin,
   zlib,
 }:
@@ -92,6 +93,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = [
     ninja
     pkg-config
+    writableTmpDirAsHomeHook
   ]
   ++ lib.optionals python3.isPyPy [
     # Several tests hardcode python3.
@@ -153,9 +155,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       ]
     ))
     ++ [
-      ''HOME="$TMPDIR" ${
-        if python3.isPyPy then python3.interpreter else "python"
-      } ./run_project_tests.py''
+      "${if python3.isPyPy then python3.interpreter else "python"} ./run_project_tests.py"
       "runHook postCheck"
     ]
   );
