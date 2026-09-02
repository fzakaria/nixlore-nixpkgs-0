From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: enable unbound
Date: Wed, 02 Sep 2026 03:45:33 +0000
Message-ID: <558988.patch.5a253ccaa3ad@nixpkgs.nixlore.dev>
In-Reply-To: <558988@nixpkgs.nixlore.dev>
References: <558988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558988/commits/5a253ccaa3ad2d0e48e397b4deea57a91c816dc5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to use domain names instead of IP addresses, e.g. when
configuring openflow controller for ovs-vswitchd.
---
 pkgs/by-name/op/openvswitch/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 74222ad18979..37f67274fad0 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -24,6 +24,7 @@
   python3,
   sphinxHook,
   tcpdump,
+  unbound,
   util-linux,
   which,
 }:
@@ -74,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     procps
     python3
+    unbound
     util-linux
     which
   ]
@@ -126,6 +128,9 @@ stdenv.mkDerivation (finalAttrs: {
     export TESTSUITEFLAGS="-j$NIX_BUILD_CORES"
     export RECHECK=yes
 
+    # Nix sandbox has no /etc/resolv.conf
+    export OVS_RESOLV_CONF=/dev/null
+
     patchShebangs tests/
   '';
 
