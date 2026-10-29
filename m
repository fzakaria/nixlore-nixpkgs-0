From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] filezilla, fzssh, libfilezilla: add updateScript
Date: Thu, 29 Oct 2026 10:16:34 +0000
Message-ID: <580451.patch.361492bae748@nixpkgs.nixlore.dev>
In-Reply-To: <580451@nixpkgs.nixlore.dev>
References: <580451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580451/commits/361492bae748e147751fd6312929df961a2730a4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update can't list versions from sources.archlinux.org, so use
directoryListingUpdater, which reads the directory of src.url.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fi/filezilla/package.nix    | 3 +++
 pkgs/by-name/fz/fzssh/package.nix        | 3 +++
 pkgs/by-name/li/libfilezilla/package.nix | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
index 415d5f867cc7..78fd568f8420 100644
--- a/pkgs/by-name/fi/filezilla/package.nix
+++ b/pkgs/by-name/fi/filezilla/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   cppunit,
   dbus,
+  directoryListingUpdater,
   fzssh,
   gettext,
   gnutls,
@@ -102,6 +103,8 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  passthru.updateScript = directoryListingUpdater { };
+
   meta = {
     homepage = "https://filezilla-project.org/";
     description = "Graphical FTP, FTPS and SFTP client";
diff --git a/pkgs/by-name/fz/fzssh/package.nix b/pkgs/by-name/fz/fzssh/package.nix
index 0f0fd7b0bc73..967b7e965ed2 100644
--- a/pkgs/by-name/fz/fzssh/package.nix
+++ b/pkgs/by-name/fz/fzssh/package.nix
@@ -1,4 +1,5 @@
 {
+  directoryListingUpdater,
   fetchurl,
   lib,
   libargon2,
@@ -39,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.updateScript = directoryListingUpdater { };
+
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
diff --git a/pkgs/by-name/li/libfilezilla/package.nix b/pkgs/by-name/li/libfilezilla/package.nix
index 9588d1d3154f..e198fdb46432 100644
--- a/pkgs/by-name/li/libfilezilla/package.nix
+++ b/pkgs/by-name/li/libfilezilla/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   autoreconfHook,
   cppunit,
+  directoryListingUpdater,
   gettext,
   gnutls,
   nettle,
@@ -56,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
   # socket_test connects over loopback
   __darwinAllowLocalNetworking = true;
 
+  passthru.updateScript = directoryListingUpdater { };
+
   meta = {
     homepage = "https://lib.filezilla-project.org/";
     description = "Modern C++ library, offering some basic functionality to build high-performing, platform-independent programs";
