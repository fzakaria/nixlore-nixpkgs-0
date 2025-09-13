From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-lc: disable werror
Date: Sat, 13 Sep 2025 04:34:53 +0000
Message-ID: <442548.patch.f7d7829abdae@nixpkgs.nixlore.dev>
In-Reply-To: <442548@nixpkgs.nixlore.dev>
References: <442548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442548/commits/f7d7829abdae0ed9bf1787d262e07383d36ba25f
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-lc/package.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 7bc5e705d8f9..d81220b78b14 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -46,19 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isGNU [
-      # Needed with GCC 12 but breaks on darwin (with clang)
-      "-Wno-error=stringop-overflow"
-    ]
-  );
-
-  postFixup = ''
-    for f in $out/lib/crypto/cmake/*/crypto-targets.cmake; do
-      substituteInPlace "$f" \
-        --replace-fail 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES ""'
-    done
-  '';
+  env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
   __darwinAllowLocalNetworking = true;
 
