From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ccid: use fetchFromGitHub
Date: Thu, 24 Jul 2025 22:12:07 +0000
Message-ID: <428170.patch.744bb9139aab@nixpkgs.nixlore.dev>
In-Reply-To: <428170@nixpkgs.nixlore.dev>
References: <428170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428170/commits/744bb9139aab9e81915eedcd0df47a8c14b63a7c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccid/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cc/ccid/package.nix b/pkgs/by-name/cc/ccid/package.nix
index b0a6702a1cd0..c18ad31b92d2 100644
--- a/pkgs/by-name/cc/ccid/package.nix
+++ b/pkgs/by-name/cc/ccid/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   flex,
-  gitUpdater,
   libusb1,
   meson,
   ninja,
+  nix-update-script,
   pcsclite,
   perl,
   pkg-config,
@@ -17,9 +17,11 @@ stdenv.mkDerivation rec {
   pname = "ccid";
   version = "1.6.2";
 
-  src = fetchurl {
-    url = "https://ccid.apdu.fr/files/${pname}-${version}.tar.xz";
-    hash = "sha256-QZWEEJUBV+Yi+dkcnnjHtwjbdOIvcRkMWB0k0gVk1Ek=";
+  src = fetchFromGitHub {
+    owner = "LudovicRousseau";
+    repo = "CCID";
+    tag = version;
+    hash = "sha256-n7rOjnLZH4RLmddtBycr3FK2Bi/OLR+9IjWBRbWjnUw=";
   };
 
   postPatch = ''
@@ -65,9 +67,7 @@ stdenv.mkDerivation rec {
   # usually getting stripped.
   stripDebugList = [ "pcsc" ];
 
-  passthru.updateScript = gitUpdater {
-    url = "https://salsa.debian.org/rousseau/CCID.git";
-  };
+  passthru.updateScript = nix-update-script { };
 
   installCheckPhase =
     let
