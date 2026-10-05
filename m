From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcec: split outputs
Date: Mon, 05 Oct 2026 11:51:16 +0000
Message-ID: <570484.patch.2bb25fbd178a@nixpkgs.nixlore.dev>
In-Reply-To: <570484@nixpkgs.nixlore.dev>
References: <570484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570484/commits/2bb25fbd178a72f2dfafdcce71d1a505a8478f00
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/li/libcec/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcec/package.nix b/pkgs/by-name/li/libcec/package.nix
index a31b9b1c2a60..b2888179f74f 100644
--- a/pkgs/by-name/li/libcec/package.nix
+++ b/pkgs/by-name/li/libcec/package.nix
@@ -24,9 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-teh4w6pDn0HJ9W0FnqhnMYFBd6JxgK9QYfVqYHXviiI=";
   };
 
-  # Fix dlopen path
+  # 1. Fix dlopen path
+  # 2. Fix include directory for pkg-config: https://github.com/Pulse-Eight/libcec/pull/754
   postPatch = ''
-    substituteInPlace include/cecloader.h --replace-fail "\"libcec." "\"$out/lib/libcec."
+    substituteInPlace include/cecloader.h --replace-fail "\"libcec." "\"$lib/lib/libcec."
+    substituteInPlace src/libcec/CMakeLists.txt \
+      --replace-fail "\''${CMAKE_INSTALL_PREFIX}/include" "\''${CMAKE_INSTALL_INCLUDEDIR}"
   '';
 
   nativeBuildInputs = [
@@ -48,6 +51,12 @@ stdenv.mkDerivation (finalAttrs: {
     "-DHAVE_LINUX_API=1"
   ];
 
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
   meta = {
     description = "Allows you (with the right hardware) to control your device with your TV remote control using existing HDMI cabling";
     homepage = "http://libcec.pulse-eight.com";
