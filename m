From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ovn: split out lib, man, dev, and tools
Date: Tue, 16 Sep 2025 22:42:40 +0000
Message-ID: <443589.patch.fb21562ad7ba@nixpkgs.nixlore.dev>
In-Reply-To: <443589@nixpkgs.nixlore.dev>
References: <443589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443589/commits/fb21562ad7baea5dc850ea0300746f2d16e82a2c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This drastically reduces the size of the main service closure, mainly
because python is no longer in it (used for auxiliary client side
debug tools).

For static build, closure size went 387.7M -> 115.0M.
---
 pkgs/by-name/ov/ovn/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index a9f06b176eeb..ba05304c0f67 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -32,6 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  outputs = [
+    "out"
+    "lib"
+    "man"
+    "dev"
+    "tools"
+  ];
+
   patches = [
     # Fix test failure with musl libc.
     (fetchpatch {
@@ -91,6 +99,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
+    moveToOutput 'share/ovn/bugtool-plugins' "$tools"
+    moveToOutput 'share/ovn/scripts/ovn-bugtool-*' "$tools"
+
+    moveToOutput 'bin/ovn-detrace' "$tools"
+    moveToOutput 'bin/ovn_detrace*' "$tools"
+    moveToOutput 'bin/ovn-trace' "$tools"
+    moveToOutput 'bin/ovn-debug' "$tools"
+    moveToOutput 'bin/ovn-docker*' "$tools"
+
     sed -i '/chown -R $INSTALL_USER:$INSTALL_GROUP $ovn_etcdir/d' $out/share/ovn/scripts/ovn-ctl
 
     mkdir -vp $out/share/openvswitch/scripts
