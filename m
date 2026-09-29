From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] musl: split libc.a into separate static output
Date: Tue, 29 Sep 2026 03:23:16 +0000
Message-ID: <568099.patch.6dbf885085e9@nixpkgs.nixlore.dev>
In-Reply-To: <568099@nixpkgs.nixlore.dev>
References: <568099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568099/commits/6dbf885085e964f0af3b7a176b2df912cda62efc
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

musl's libc.a is ~3MB and is never used in dynamically-linked pkgsMusl. Splitting this
into a seperate output allows for this to only be fetched when actually needed.

Context: I have a ~31MB image using dynamically linked musl, meaning that libc.a here
is actually ~10% of the entire image.

(cherry picked from commit 1bb94dd13ad388c6b279a046afaa292e56312491)
---
 pkgs/by-name/mu/musl/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index d58e1892367c..0c98a01d8215 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "bin"
     "dev"
+    "static"
   ];
 
   dontDisableStatic = true;
@@ -172,6 +173,13 @@ stdenv.mkDerivation (finalAttrs: {
     install -D ${queue_h} $dev/include/sys/queue.h
     install -D ${cdefs_h} $dev/include/sys/cdefs.h
     install -D ${tree_h} $dev/include/sys/tree.h
+  ''
+  + ''
+    mkdir -p $static/lib
+    mv $out/lib/*.a $static/lib
+    for a in $static/lib/lib*_nonshared.a; do
+      if [ -e "$a" ]; then mv "$a" $out/lib; fi
+    done
   '';
 
   passthru = {
