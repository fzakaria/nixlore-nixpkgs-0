From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xercesc: modernize
Date: Wed, 09 Dec 2026 01:58:13 +0000
Message-ID: <599667.patch.cf8685657913@nixpkgs.nixlore.dev>
In-Reply-To: <599667@nixpkgs.nixlore.dev>
References: <599667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599667/commits/cf8685657913a4bcedcc9a869ae09001ffe76077
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* autotools -> cmake
* fetching source tarball -> fetchFromGithub
---
 pkgs/by-name/xe/xercesc/package.nix | 31 ++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/xe/xercesc/package.nix b/pkgs/by-name/xe/xercesc/package.nix
index 50c675ba947f..f0236fb74455 100644
--- a/pkgs/by-name/xe/xercesc/package.nix
+++ b/pkgs/by-name/xe/xercesc/package.nix
@@ -1,30 +1,43 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
   curl,
   icu,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "xerces-c";
   version = "3.3.0";
 
-  src = fetchurl {
-    url = "mirror://apache/xerces/c/3/sources/xerces-c-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-lVXx0G+CmH+7RliGJwVRV0BBT9NLTbatLtdqLcCNO94=";
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "xerces-c";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zdyA3+4TjE3oDZcWHBH7PyUXY2Z0sxoXEM0F8wrMxko=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "set(CMAKE_CXX_STANDARD 14)" "set(CMAKE_CXX_STANDARD 17)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
   buildInputs = [
     curl
     icu
   ];
 
-  configureFlags = [
+  cmakeFlags = [
     # Disable SSE2 extensions on platforms for which they are not enabled by default
-    "--disable-sse2"
-    "--enable-netaccessor-curl"
-    "--enable-transcoder-icu"
+    (lib.cmakeBool "sse2" false)
+    (lib.cmakeFeature "network-accessor" "curl")
+    (lib.cmakeFeature "transcoder" "icu")
   ];
 
   enableParallelBuilding = true;
