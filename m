From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scd2html: pull upstream `gcc-16` fix
Date: Tue, 06 Oct 2026 20:57:38 +0000
Message-ID: <571048.patch.aa4efc0a45da@nixpkgs.nixlore.dev>
In-Reply-To: <571048@nixpkgs.nixlore.dev>
References: <571048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571048/commits/aa4efc0a45da0f9fa2fb4c698c4681b318094b4f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the build fails on `master` as
https://hydra.nixos.org/build/347274767:

```
src/main.c:255:13: error: variable 'i' set but not used [-Werror=unused-but-set-variable=]
  255 |         int i = 0;
      |             ^
```
---
 pkgs/by-name/sc/scd2html/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scd2html/package.nix b/pkgs/by-name/sc/scd2html/package.nix
index b49b56396ad1..d3a4ae2019c9 100644
--- a/pkgs/by-name/sc/scd2html/package.nix
+++ b/pkgs/by-name/sc/scd2html/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromSourcehut,
+  fetchpatch,
   scdoc,
 }:
 
@@ -16,6 +17,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-oZSHv5n/WOrvy77tC94Z8pYugLpHkcv7U1PrzR+8fHM=";
   };
 
+  patches = [
+    # gcc-16 fix
+    (fetchpatch {
+      name = "gcc-16.patch";
+      url = "https://git.sr.ht/~bitfehler/scd2html/commit/7fd6434fe74dc08cb8cbd15b9bfc374a87ec0d11.patch";
+      hash = "sha256-go4tfb44l89lATt6gWgiOx1z8H0Xe48eHiCV/lgTMVM=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -24,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace Makefile \
-      --replace "LDFLAGS+=-static" "LDFLAGS+="
+      --replace-fail "LDFLAGS+=-static" "LDFLAGS+="
   '';
 
   makeFlags = [
