From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] filezilla, fzssh, libfilezilla: enable tests
Date: Thu, 29 Oct 2026 10:16:33 +0000
Message-ID: <580451.patch.8b6a64161a54@nixpkgs.nixlore.dev>
In-Reply-To: <580451@nixpkgs.nixlore.dev>
References: <580451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580451/commits/8b6a64161a5440e2c61602f31ecd000429302186
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libfilezilla's string_test needs a UTF-8 locale, and its socket_test
needs loopback networking in the darwin sandbox.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fi/filezilla/package.nix    |  5 +++++
 pkgs/by-name/fz/fzssh/package.nix        |  2 ++
 pkgs/by-name/li/libfilezilla/package.nix | 14 ++++++++++++++
 3 files changed, 21 insertions(+)

diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
index 0bea5b04c71d..415d5f867cc7 100644
--- a/pkgs/by-name/fi/filezilla/package.nix
+++ b/pkgs/by-name/fi/filezilla/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
+  cppunit,
   dbus,
   fzssh,
   gettext,
@@ -80,6 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  doCheck = true;
+
+  checkInputs = [ cppunit ];
+
   # On macOS, FileZilla only looks for its resources inside the app bundle.
   # Upstream's bundle carries copies of all dylibs in Frameworks, which our
   # installed binary doesn't use.
diff --git a/pkgs/by-name/fz/fzssh/package.nix b/pkgs/by-name/fz/fzssh/package.nix
index d2ab5d4d3ccb..0f0fd7b0bc73 100644
--- a/pkgs/by-name/fz/fzssh/package.nix
+++ b/pkgs/by-name/fz/fzssh/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     nettle
   ];
 
+  doCheck = true;
+
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
diff --git a/pkgs/by-name/li/libfilezilla/package.nix b/pkgs/by-name/li/libfilezilla/package.nix
index 36f22a6a9305..9588d1d3154f 100644
--- a/pkgs/by-name/li/libfilezilla/package.nix
+++ b/pkgs/by-name/li/libfilezilla/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
+  cppunit,
   gettext,
   gnutls,
   nettle,
@@ -42,6 +43,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  doCheck = true;
+
+  checkInputs = [ cppunit ];
+
+  # string_test::test_conversion2 converts non-ASCII text through the
+  # locale charset and fails in the C locale
+  preCheck = ''
+    export LC_ALL=C.UTF-8
+  '';
+
+  # socket_test connects over loopback
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     homepage = "https://lib.filezilla-project.org/";
     description = "Modern C++ library, offering some basic functionality to build high-performing, platform-independent programs";
