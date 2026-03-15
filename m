From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qemu: Clean up the buildInputs list
Date: Sun, 15 Mar 2026 09:03:30 +0000
Message-ID: <500024.patch.c221e2361853@nixpkgs.nixlore.dev>
In-Reply-To: <500024@nixpkgs.nixlore.dev>
References: <500024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500024/commits/c221e23618539f50989256f8d789793632638c61
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #499871 gnutls in buildInputs remained in its original place to avoid
excessive rebuilds. Clean it up by moving it to the existing
`lib.optionals (!userOnly)` block.
---
 pkgs/by-name/qe/qemu/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 67dad8576941..53a20e72d7a3 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -180,9 +180,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
+    zlib
   ]
-  ++ lib.optionals (!userOnly) [ gnutls ]
-  ++ [ zlib ]
   ++ lib.optionals (!minimal) [
     dtc
     pixman
@@ -193,7 +192,10 @@ stdenv.mkDerivation (finalAttrs: {
     libslirp
     libcbor
   ]
-  ++ lib.optionals (!userOnly) [ curl ]
+  ++ lib.optionals (!userOnly) [
+    curl
+    gnutls
+  ]
   ++ lib.optionals ncursesSupport [ ncurses ]
   ++ lib.optionals seccompSupport [ libseccomp ]
   ++ lib.optionals numaSupport [ numactl ]
