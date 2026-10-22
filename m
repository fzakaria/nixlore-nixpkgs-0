From: "Redger Xu" <redgerxu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn: 2.6.23 -> 2.7.8
Date: Thu, 22 Oct 2026 23:37:19 +0000
Message-ID: <577570.patch.cf8bda830551@nixpkgs.nixlore.dev>
In-Reply-To: <577570@nixpkgs.nixlore.dev>
References: <577570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577570/commits/cf8bda830551965e247c072133e7a10ca571643a
X-GitHub-Login: regarager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md           | 5 +++++
 nixos/tests/initrd-network-openvpn/default.nix | 1 +
 nixos/tests/initrd-network-openvpn/initrd.ovpn | 3 +++
 pkgs/tools/networking/openvpn/default.nix      | 4 ++--
 4 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index cd1e79d133fb..7b0d5f8f6503 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -372,6 +372,11 @@
 
 - `qlcplus` has been updated to 5.2.2 and now uses its new Qt 6 based interface.
 
+- `openvpn` has been updated to 2.7.8. Configurations using a static pre-shared key
+  (`secret`) without TLS must now explicitly opt in with
+  `allow-deprecated-insecure-static-crypto`, or migrate to TLS. Static-key mode
+  without TLS is deprecated and will be removed in OpenVPN 2.8.
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/tests/initrd-network-openvpn/default.nix b/nixos/tests/initrd-network-openvpn/default.nix
index 61e1b2dae830..170d9e84bf24 100644
--- a/nixos/tests/initrd-network-openvpn/default.nix
+++ b/nixos/tests/initrd-network-openvpn/default.nix
@@ -106,6 +106,7 @@ import ../make-test-python.nix (
                 dev tun0
                 ifconfig 10.8.0.1 10.8.0.2
                 cipher AES-256-CBC
+                allow-deprecated-insecure-static-crypto
                 ${secretblock}
               '';
             };
diff --git a/nixos/tests/initrd-network-openvpn/initrd.ovpn b/nixos/tests/initrd-network-openvpn/initrd.ovpn
index 3ada4130e868..258829f5e122 100644
--- a/nixos/tests/initrd-network-openvpn/initrd.ovpn
+++ b/nixos/tests/initrd-network-openvpn/initrd.ovpn
@@ -4,6 +4,9 @@ ifconfig 10.8.0.2 10.8.0.1
 # Only force VLAN 2 through the VPN
 route 192.168.2.0 255.255.255.0 10.8.0.1
 cipher AES-256-CBC
+# OpenVPN 2.7+ requires an explicit opt-in for static-key configurations
+# without TLS.
+allow-deprecated-insecure-static-crypto
 secret [inline]
 <secret>
 #
diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index f188f79be11f..7a5bec8d9273 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvpn";
-  version = "2.6.23";
+  version = "2.7.8";
 
   src = fetchurl {
     url = "https://swupdate.openvpn.net/community/releases/openvpn-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QEHHCRYr7BMlq/WqjPJ6JVzEd8Y0sV7jEEEccB/ECpY=";
+    hash = "sha256-wHDR0kQLWm/KbCxoZFyYzUkhFqw2708JRhdxFVMsjjY=";
   };
 
   nativeBuildInputs = [
