From: "Pieter" <pieter.kn0101@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: add aarch64-linux support
Date: Mon, 31 Aug 2026 20:46:55 +0000
Message-ID: <558540.patch.419f0210df3f@nixpkgs.nixlore.dev>
In-Reply-To: <558540@nixpkgs.nixlore.dev>
References: <558540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558540/commits/419f0210df3f05d3f125b5d6395cc7f844ebdfe1
X-GitHub-Login: pieter0101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twingate/package.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index b0abdad761ed..33f292df0e81 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -12,14 +12,25 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "twingate";
+let
   version = "2026.160.6555";
 
-  src = fetchurl {
-    url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-Sk2pALZtcraNpca6wkDiPCvWgU0hYlSeiwwszfZeKeM=";
+  sources = {
+    x86_64-linux = {
+      url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
+      hash = "sha256-Sk2pALZtcraNpca6wkDiPCvWgU0hYlSeiwwszfZeKeM=";
+    };
+    aarch64-linux = {
+      url = "https://binaries.twingate.com/client/linux/DEB/aarch64/${version}/twingate-arm64.deb";
+      hash = "sha256-rK6bSSdkCNWHpOpojHn+CtZejiy6jarCb34aumBbmbs=";
+    };
   };
+in
+stdenv.mkDerivation {
+  pname = "twingate";
+  inherit version;
+
+  src = fetchurl sources.${stdenv.hostPlatform.system};
 
   buildInputs = [
     dbus
@@ -57,6 +68,9 @@ stdenv.mkDerivation rec {
     description = "Twingate Client";
     homepage = "https://twingate.com";
     license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 }
