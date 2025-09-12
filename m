From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] pkgsStatic.ovn: build ovs lib with ssl support
Date: Fri, 12 Sep 2025 02:26:01 +0000
Message-ID: <442257.patch.22d8b2d665ce@nixpkgs.nixlore.dev>
In-Reply-To: <442257@nixpkgs.nixlore.dev>
References: <442257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442257/commits/22d8b2d665cecee1a45f250d239e164888ae7663
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the patch, ovs lib was built without ssl support. It became
apparent once we enabled tests - which now fail due to lack of ssl
support in ovs services.
---
 pkgs/by-name/ov/ovn/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 867fb1a5ae04..ab38619a3ba9 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -14,7 +14,9 @@
   unbound,
   xdp-tools,
 }:
-
+let
+  withOpensslConfigureFlag = "--with-openssl=${lib.getLib openssl.dev}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ovn";
   version = "25.09.0";
@@ -58,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = ''
     pushd ovs
     ./boot.sh
-    ./configure --with-dbdir=/var/lib/openvswitch
+    ./configure --with-dbdir=/var/lib/openvswitch ${lib.optionalString stdenv.hostPlatform.isStatic withOpensslConfigureFlag}
     make -j $NIX_BUILD_CORES
     popd
   '';
@@ -70,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--sbindir=$(out)/bin"
     "--enable-ssl"
   ]
-  ++ lib.optional stdenv.hostPlatform.isStatic "--with-openssl=${lib.getLib openssl.dev}";
+  ++ lib.optional stdenv.hostPlatform.isStatic withOpensslConfigureFlag;
 
   enableParallelBuilding = true;
 
