From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] calls: 49.1.1 -> 50.0
Date: Thu, 06 Aug 2026 13:31:11 +0000
Message-ID: <549878.patch.b45e4ac3d457@nixpkgs.nixlore.dev>
In-Reply-To: <549878@nixpkgs.nixlore.dev>
References: <549878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549878/commits/b45e4ac3d4578b5b6a7241a6f16094cc4974e244
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- changed from fetchFromGitlab to fetchurl - libcall-ui is now included via a meson subproject, not a git submodule, the tarball contains it
- added some new dependencies

(cherry picked from commit 45af68251f52a6614e481ed9bd8ba2ebb7e9d617)
---
 pkgs/by-name/ca/calls/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/calls/package.nix b/pkgs/by-name/ca/calls/package.nix
index 6b395f00c29a..911701b3a77a 100644
--- a/pkgs/by-name/ca/calls/package.nix
+++ b/pkgs/by-name/ca/calls/package.nix
@@ -1,14 +1,16 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchurl,
   meson,
   mesonEmulatorHook,
   ninja,
   pkg-config,
   libadwaita,
   libsecret,
+  mobile-broadband-provider-info,
   modemmanager,
+  gmobile,
   gtk4,
   gom,
   gsound,
@@ -36,15 +38,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "calls";
-  version = "49.1.1";
+  version = "50.0";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "calls";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-fqvfzdk1szNFm4aRRGNDaA/AmjJdQjBsMhvEolEetE0=";
+  src = fetchurl {
+    url = "mirror://gnome/sources/calls/${lib.versions.major finalAttrs.version}/calls-${finalAttrs.version}.tar.xz";
+    hash = "sha256-8ozMjm+8UHnnuLXRGlUZabtw2QXl7ZDRsdho8SBFxy8=";
   };
 
   outputs = [
@@ -73,6 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     modemmanager
     libadwaita
     libsecret
+    mobile-broadband-provider-info
+    gmobile
     evolution-data-server-gtk4 # UI part not needed, using gtk4 variant (over the default of gtk3) to reduce closure.
     folks
     gom
