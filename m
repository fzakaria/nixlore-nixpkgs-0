From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cataclysm-dda: fix build on darwin
Date: Fri, 13 Nov 2026 05:17:10 +0000
Message-ID: <587512.patch.494c833789ba@nixpkgs.nixlore.dev>
In-Reply-To: <587512@nixpkgs.nixlore.dev>
References: <587512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587512/commits/494c833789baae53c03b44c1ffdfe4a882f80f91
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ca/cataclysm-dda/common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ca/cataclysm-dda/common.nix b/pkgs/by-name/ca/cataclysm-dda/common.nix
index f22c3645f7af..035f3c8f6fb9 100644
--- a/pkgs/by-name/ca/cataclysm-dda/common.nix
+++ b/pkgs/by-name/ca/cataclysm-dda/common.nix
@@ -42,6 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs lang/compile_mo.sh
     substituteInPlace data/fontdata.json \
       --replace-fail 'data/font/' 'font/'
+  ''
+  # The Makefile hardcodes a macOS deployment target older than libc++ supports, and builds
+  # with -Werror
+  + optionalString stdenv.hostPlatform.isDarwin ''
+    sed -i 's/-mmacosx-version-min=[0-9.]*/-mmacosx-version-min=${stdenv.hostPlatform.darwinMinVersion}/' Makefile
   '';
 
   env.NIX_CFLAGS_COMPILE = toString (
@@ -67,6 +72,9 @@ stdenv.mkDerivation (finalAttrs: {
     "NATIVE=osx"
     "CLANG=1"
     "OSX_MIN=${stdenv.hostPlatform.darwinMinVersion}"
+    # The tests are only built, not run or installed, and new_character_test.cpp's std::less
+    # specialization fails to compile with libc++ 22
+    "TESTS=0"
   ];
 
   postInstall =
