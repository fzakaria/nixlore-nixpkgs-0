From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libblockdev: make escrow optional, disable by default
Date: Sat, 05 Dec 2026 16:04:13 +0000
Message-ID: <597991.patch.fcc594b15517@nixpkgs.nixlore.dev>
In-Reply-To: <597991@nixpkgs.nixlore.dev>
References: <597991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597991/commits/fcc594b15517f16d10b980215779df4d4e660919
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on https://github.com/storaged-project/libblockdev/pull/339/changes

The `volume_key` dependency adds gpg as a dependency to udisks2.
The upstream `volume_key` repo also never migrated away from pagure after
it went read-only as far as i can tell, and is unmaintained in nixpkgs.

It is possible people are actually using this, in which case we can just
land a revert or toggle the default back to building with `volume_key`.
---
 pkgs/by-name/li/libblockdev/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libblockdev/package.nix b/pkgs/by-name/li/libblockdev/package.nix
index e0c73ed21e7b..0ef03e4fe18a 100644
--- a/pkgs/by-name/li/libblockdev/package.nix
+++ b/pkgs/by-name/li/libblockdev/package.nix
@@ -18,7 +18,6 @@
   libbytesize,
   libndctl,
   nss,
-  volume_key,
   libxslt,
   docbook_xsl,
   gptfdisk,
@@ -32,6 +31,8 @@
   libatasmart,
   json-glib,
   nix-update-script,
+  withEscrow ? false,
+  volume_key,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libblockdev";
@@ -59,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--with-python_prefix=${placeholder "python"}"
+  ]
+  ++ lib.optionals (!withEscrow) [
+    "--without-escrow" # cuts the gpg dependency chain
   ];
 
   strictDeps = true;
@@ -94,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
     parted
     udev
     util-linux
+  ]
+  ++ lib.optionals withEscrow [
     volume_key
   ];
 
