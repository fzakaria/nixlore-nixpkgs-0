From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinysparql: 3.11.1 -> 3.12.0
Date: Tue, 20 Oct 2026 20:56:01 +0000
Message-ID: <576547.patch.8406b10fbde8@nixpkgs.nixlore.dev>
In-Reply-To: <576547@nixpkgs.nixlore.dev>
References: <576547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576547/commits/8406b10fbde8805991f5b32a626ab2af7ce92e4e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.gnome.org/GNOME/tinysparql/-/blob/3.12.0/NEWS
---
 pkgs/by-name/ti/tinysparql/package.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index aeeae95159df..cb15d41c75f0 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchurl,
-  fetchpatch,
   gettext,
   meson,
   mesonEmulatorHook,
@@ -35,7 +34,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinysparql";
-  version = "3.11.1";
+  version = "3.12.0";
 
   outputs = [
     "out"
@@ -47,21 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     url =
       with finalAttrs;
       "mirror://gnome/sources/tinysparql/${lib.versions.majorMinor version}/tinysparql-${version}.tar.xz";
-    hash = "sha256-z9RgIe4VFK1DXnFPeqHsenh8f1FqlPTHQ4iX7j1uyh4=";
+    hash = "sha256-QOPjrpgRrgepSsff6CWfIYZ567HJvJjXqzRbJAWSa1c=";
   };
 
-  patches = [
-    # sqlite changed the precision of float <-> text conversions, causing
-    # failures in the test suite. patch here until this appears in a release.
-    # https://gitlab.gnome.org/GNOME/tinysparql/-/work_items/496
-    # https://gitlab.gnome.org/GNOME/tinysparql/-/merge_requests/811
-    (fetchpatch {
-      name = "tinysparql-sqlite-double-value-precision.patch";
-      url = "https://gitlab.gnome.org/GNOME/tinysparql/-/commit/47d5bf9313d0ccb1feb7169eed9047d0e1597a39.patch";
-      hash = "sha256-k6eELZCEEtD8s7GiMckjTlf6QcAiUNY1Mraw7GROsm4=";
-    })
-  ];
-
   strictDeps = true;
 
   depsBuildBuild = [
