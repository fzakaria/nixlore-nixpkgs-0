From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] fltk: use replace-fail for substitute
Date: Fri, 26 Sep 2025 12:05:17 +0000
Message-ID: <446331.patch.c55e8f9a0de2@nixpkgs.nixlore.dev>
In-Reply-To: <446331@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331/commits/c55e8f9a0de2cbb2c7e99d091491351bc1f7ac2f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fltk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
index 433c071a52d7..3181bb038ea8 100644
--- a/pkgs/development/libraries/fltk/default.nix
+++ b/pkgs/development/libraries/fltk/default.nix
@@ -185,7 +185,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     substituteInPlace $out/bin/fltk-config \
-      --replace "/$out/" "/"
+      --replace-fail "/$out/" "/"
   '';
 
   meta = {
