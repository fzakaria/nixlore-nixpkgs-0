From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: fix cross-compilation
Date: Tue, 17 Nov 2026 20:21:13 +0000
Message-ID: <589631.patch.a3140648bdbf@nixpkgs.nixlore.dev>
In-Reply-To: <589631@nixpkgs.nixlore.dev>
References: <589631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589631/commits/a3140648bdbfedbe8507351ebe998a13d9941108
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-lc/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index e34bc4a76cf2..33f8a0e4c37c 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -29,10 +29,8 @@ let
     runCommand "aws-lc-symbols"
       {
         inherit (aws-lc) src;
-        nativeBuildInputs = [
-          writableTmpDirAsHomeHook
-          go
-        ];
+        depsBuildBuild = [ go ];
+        nativeBuildInputs = [ writableTmpDirAsHomeHook ];
       }
       ''
         cd "$src"
@@ -67,11 +65,12 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  depsBuildBuild = [ go ];
+
   nativeBuildInputs = [
     writableTmpDirAsHomeHook
     cmake
     ninja
-    go
     perl
   ]
   ++ lib.optionals withRustBindings [
