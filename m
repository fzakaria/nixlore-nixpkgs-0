From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] davix: 0.8.7 -> 0.8.10
Date: Sat, 11 Oct 2025 10:27:56 +0000
Message-ID: <450957.patch.cea83129b05e@nixpkgs.nixlore.dev>
In-Reply-To: <450957@nixpkgs.nixlore.dev>
References: <450957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450957/commits/cea83129b05e4c6c42c7fdd6e1955b78a9c03367
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade davix and include patch for CMake 4 compatability.
---
 pkgs/by-name/da/davix/package.nix | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/da/davix/package.nix b/pkgs/by-name/da/davix/package.nix
index 5bdecbd6dff3..628c1d5b4cb6 100644
--- a/pkgs/by-name/da/davix/package.nix
+++ b/pkgs/by-name/da/davix/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchpatch,
+  fetchFromGitHub,
   cmake,
   pkg-config,
   openssl,
   libxml2,
-  boost,
   python3,
   libuuid,
   curl,
@@ -27,7 +27,7 @@ let
   boolToUpper = b: lib.toUpper (lib.boolToString b);
 in
 stdenv.mkDerivation rec {
-  version = "0.8.7";
+  version = "0.8.10";
   pname = "davix" + lib.optionalString enableThirdPartyCopy "-copy";
   nativeBuildInputs = [
     cmake
@@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
     python3
   ];
   buildInputs = [
-    boost
     curl
     libxml2
     openssl
@@ -44,14 +43,11 @@ stdenv.mkDerivation rec {
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) libuuid
   ++ lib.optional enableThirdPartyCopy gsoap;
 
-  # using the url below since the github release page states
-  # "please ignore the GitHub-generated tarballs, as they are incomplete"
-  # https://github.com/cern-fts/davix/releases/tag/R_0_8_0
-  src = fetchurl {
-    url = "https://github.com/cern-fts/davix/releases/download/R_${
-      lib.replaceStrings [ "." ] [ "_" ] version
-    }/davix-${version}.tar.gz";
-    sha256 = "sha256-eMJOFO3X5OVgOS1nFH7IZYwqoNNkBBW99rxROvz2leY=";
+  src = fetchFromGitHub {
+    owner = "cern-fts";
+    repo = "davix";
+    rev = "refs/tags/R_${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-n4NeHBgQwGwgHAFQzPc3oEP9k3F/sqrTmkI/zHW+Miw=";
   };
 
   preConfigure = ''
@@ -61,6 +57,7 @@ stdenv.mkDerivation rec {
   '';
 
   cmakeFlags = [
+    "-DDAVIX_TESTS=OFF"
     "-DENABLE_TOOLS=${boolToUpper enableTools}"
     "-DEMBEDDED_LIBCURL=OFF"
     "-DLIBCURL_BACKEND_BY_DEFAULT=${boolToUpper defaultToLibcurl}"
@@ -69,6 +66,14 @@ stdenv.mkDerivation rec {
     "-DENABLE_THIRD_PARTY_COPY=${boolToUpper enableThirdPartyCopy}"
   ];
 
+  patches = [
+    # Update CMake minimum requirement and supported versions, backport from unreleased davix 0.8.11
+    (fetchpatch {
+      url = "https://github.com/cern-fts/davix/commit/687d424c9f87888c94d96f3ea010de11ef70cd23.patch";
+      hash = "sha256-FNXOQrY0gsMK+D4jwbJmYyEqD3lFui0giXUd+Rr0jLk=";
+    })
+  ];
+
   meta = with lib; {
     description = "Toolkit for Http-based file management";
 
