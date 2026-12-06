From: "danielrousseaug" <danielrousseaug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-full: fix libsodium detection
Date: Sun, 06 Dec 2026 23:24:16 +0000
Message-ID: <598501.patch.b9723648f613@nixpkgs.nixlore.dev>
In-Reply-To: <598501@nixpkgs.nixlore.dev>
References: <598501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598501/commits/b9723648f6136ef3b4b31f465056cff813cbd84d
X-GitHub-Login: danielrousseaug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/applications/editors/vim/full.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index ae21d1401f50..7e529e73a43d 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -1,6 +1,7 @@
 {
   source ? "default",
   callPackage,
+  fetchpatch,
   lib,
   stdenv,
   ncurses,
@@ -105,7 +106,15 @@ stdenv.mkDerivation {
     default = common.src; # latest release
   };
 
-  patches = [ ./cflags-prune.diff ];
+  patches = [
+    ./cflags-prune.diff
+    # https://github.com/vim/vim/pull/22103
+    (fetchpatch {
+      name = "configure-fix-libsodium-check.patch";
+      url = "https://github.com/vim/vim/commit/fb10ae9f17bbc6cd9d2814a6a8a21614b4990183.patch";
+      hash = "sha256-y13D8JCtsq5zZD4giiGf2WnHlJvvR45sCndTx7aEr4I=";
+    })
+  ];
 
   configureFlags = [
     "--with-features=${features}"
@@ -164,7 +173,7 @@ stdenv.mkDerivation {
   ++ lib.optional cscopeSupport "--enable-cscope"
   ++ lib.optional netbeansSupport "--enable-netbeans"
   ++ lib.optional ximSupport "--enable-xim"
-  ++ lib.optional sodiumSupport "--enable-sodium";
+  ++ lib.optional sodiumSupport "--enable-libsodium";
 
   nativeBuildInputs = [
     pkg-config
