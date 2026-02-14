From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_nnn:_5.1_=E2=86=92_5.2?=
Date: Sat, 14 Feb 2026 08:40:12 +0000
Message-ID: <490328.patch.b1f4e80518be@nixpkgs.nixlore.dev>
In-Reply-To: <490328@nixpkgs.nixlore.dev>
References: <490328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490328/commits/b1f4e80518be5bd2c8d9e5ea045562d2cbd54c87
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nnn/darwin-fix-file-mime-opts.patch |  6 +++---
 pkgs/by-name/nn/nnn/package.nix                     | 10 +++++-----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/nn/nnn/darwin-fix-file-mime-opts.patch b/pkgs/by-name/nn/nnn/darwin-fix-file-mime-opts.patch
index f1bf71e6b912..3175da31e4b9 100644
--- a/pkgs/by-name/nn/nnn/darwin-fix-file-mime-opts.patch
+++ b/pkgs/by-name/nn/nnn/darwin-fix-file-mime-opts.patch
@@ -1,12 +1,12 @@
 diff --git a/src/nnn.c b/src/nnn.c
-index b3c0f986..c74e1ec9 100644
+index 108e2995..eb5a440d 100644
 --- a/src/nnn.c
 +++ b/src/nnn.c
-@@ -508,9 +508,7 @@ alignas(max_align_t) static char g_pipepath[TMP_LEN_MAX];
+@@ -572,9 +572,7 @@ alignas(max_align_t) static char g_pipepath[TMP_LEN_MAX];
  static runstate g_state;
  
  /* Options to identify file MIME */
--#if defined(__APPLE__)
+-#ifdef __APPLE__
 -#define FILE_MIME_OPTS "-bIL"
 -#elif !defined(__sun) /* no MIME option for 'file' */
 +#if !defined(__sun) /* no MIME option for 'file' */
diff --git a/pkgs/by-name/nn/nnn/package.nix b/pkgs/by-name/nn/nnn/package.nix
index 001d9725bb88..760df31a7988 100644
--- a/pkgs/by-name/nn/nnn/package.nix
+++ b/pkgs/by-name/nn/nnn/package.nix
@@ -10,7 +10,7 @@
   readline,
   which,
   musl-fts,
-  pcre,
+  pcre2,
   gnused,
   # options
   conf ? null,
@@ -28,13 +28,13 @@ assert withEmojis -> (!withIcons && !withNerdIcons);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nnn";
-  version = "5.1";
+  version = "5.2";
 
   src = fetchFromGitHub {
     owner = "jarun";
     repo = "nnn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+2lFFBtaqRPBkEspCFtKl9fllbSR5MBB+4ks3Xh7vp4=";
+    hash = "sha256-u+88aDHfOZ6bSkg6ahS6eNZWj2QCwJXKW+8nHR99kic=";
   };
 
   patches = [
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ]
   ++ lib.optional stdenv.hostPlatform.isMusl musl-fts
-  ++ lib.optional withPcre pcre;
+  ++ lib.optional withPcre pcre2;
 
   env = lib.optionalAttrs stdenv.hostPlatform.isMusl {
     NIX_CFLAGS_COMPILE = "-I${musl-fts}/include";
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withIcons [ "O_ICONS=1" ]
   ++ lib.optionals withNerdIcons [ "O_NERD=1" ]
   ++ lib.optionals withEmojis [ "O_EMOJI=1" ]
-  ++ lib.optionals withPcre [ "O_PCRE=1" ]
+  ++ lib.optionals withPcre [ "O_PCRE2=1" ]
   ++ extraMakeFlags;
 
   binPath = lib.makeBinPath [
