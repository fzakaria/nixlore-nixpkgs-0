From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gpauth: 2.4.6 -> 2.5.0
Date: Sun, 14 Dec 2025 18:45:09 +0000
Message-ID: <470816.patch.33e356bf2654@nixpkgs.nixlore.dev>
In-Reply-To: <470816@nixpkgs.nixlore.dev>
References: <470816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470816/commits/33e356bf265419daad4e7c7e79ed397c2672121f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version has vendored openconnect.
---
 pkgs/by-name/gp/gpauth/package.nix   |  7 ++++---
 pkgs/by-name/gp/gpclient/package.nix | 24 ++++++++++++++++++++----
 2 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index fa02bbe03556..91fbb915397c 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -12,18 +12,19 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gpauth";
-  version = "2.4.6";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "yuezk";
     repo = "GlobalProtect-openconnect";
     rev = "v${version}";
-    hash = "sha256-AxerhMQBgEgeecKAhedokMdpra1C9iqhutPrdAQng6Q=";
+    hash = "sha256-dxRqf5iOlgJegeAqtTwoVqNHXU3eOse5eMYFknhAh2M=";
+    fetchSubmodules = true;
   };
 
   buildAndTestSubdir = "apps/gpauth";
 
-  cargoHash = "sha256-oPnBpwE8bdYgve1Dh64WNjWXClSRoHL5PVwrB1ovU6Y=";
+  cargoHash = "sha256-VkDq98Y6uBSal7m4V9vjW1XermOPOWulo3Jo34QFRsA=";
 
   nativeBuildInputs = [
     perl
diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 0412494e614b..c65830a3af13 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -3,7 +3,9 @@
   glib-networking,
   gpauth,
   makeWrapper,
-  openconnect,
+  autoconf,
+  automake,
+  libtool,
   openssl,
   perl,
   pkg-config,
@@ -13,6 +15,10 @@
   cairo,
   atk,
   gtk3,
+  libxml2,
+  p11-kit,
+  lz4,
+  gnutls,
 }:
 
 rustPlatform.buildRustPackage {
@@ -31,10 +37,14 @@ rustPlatform.buildRustPackage {
     perl
     makeWrapper
     pkg-config
+
+    # used to build vendored openconnect
+    autoconf
+    automake
+    libtool
   ];
   buildInputs = [
     gpauth
-    openconnect
     openssl
     glib-networking
     glib
@@ -42,12 +52,18 @@ rustPlatform.buildRustPackage {
     cairo
     atk
     gtk3
+
+    # used for vendored openconnect
+    libxml2
+    lz4
+    p11-kit
+    gnutls
   ];
 
   preConfigure = ''
-    substituteInPlace crates/gpapi/src/lib.rs \
+    substituteInPlace crates/common/src/constants.rs \
       --replace-fail /usr/bin/gpauth ${gpauth}/bin/gpauth
-    substituteInPlace crates/common/src/vpn_utils.rs \
+    substituteInPlace crates/openconnect/src/vpn_utils.rs \
       --replace-fail /usr/sbin/vpnc-script ${vpnc-scripts}/bin/vpnc-script
   '';
 
