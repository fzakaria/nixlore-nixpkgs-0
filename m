From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdecl: 18.5 -> 18.7.2
Date: Sat, 30 May 2026 20:03:34 +0000
Message-ID: <526104.patch.edbec5e22d57@nixpkgs.nixlore.dev>
In-Reply-To: <526104@nixpkgs.nixlore.dev>
References: <526104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526104/commits/edbec5e22d577febdf80c69b0f82be0914c0e15a
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdecl/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
index 8295f1653575..d4513ee61502 100644
--- a/pkgs/by-name/cd/cdecl/package.nix
+++ b/pkgs/by-name/cd/cdecl/package.nix
@@ -11,17 +11,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdecl";
-  version = "18.5";
+  version = "18.7.2";
 
   src = fetchFromGitHub {
     owner = "paul-j-lucas";
     repo = "cdecl";
     tag = "cdecl-${finalAttrs.version}";
-    hash = "sha256-cC098+W8cbcumBv+3ZFwGYXmens4u0aQSx5Lvw6maYM=";
+    hash = "sha256-j6NEKnc/2j4Btlo1fzTWoO0DdqRNV9iksRQCADaW3w8=";
   };
 
   strictDeps = true;
-  preConfigure = "./bootstrap";
+  preConfigure = ''
+    mkdir .git
+    ./bootstrap
+  '';
 
   nativeBuildInputs = [
     autoconf
@@ -40,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
       ++ lib.optionals stdenv.cc.isClang [
         "-Wno-error=int-conversion"
         "-Wno-error=incompatible-function-pointer-types"
+        "-Wno-implicit-function-declaration"
       ]
     );
     NIX_LDFLAGS = "-lreadline";
