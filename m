From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshlab: update patch to fix darwin build, apply it unconditionally
Date: Sat, 13 Dec 2025 21:15:07 +0000
Message-ID: <470546.patch.c6cbd1f9a0bd@nixpkgs.nixlore.dev>
In-Reply-To: <470546@nixpkgs.nixlore.dev>
References: <470546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470546/commits/c6cbd1f9a0bdfc3c0a462d79aed62f47489165e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93b7b4ebaae16c11ca20f45d148f40793829c2e1)
---
 pkgs/by-name/me/meshlab/no-plist.patch | 11 +++++++----
 pkgs/by-name/me/meshlab/package.nix    |  3 +--
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/me/meshlab/no-plist.patch b/pkgs/by-name/me/meshlab/no-plist.patch
index 7c8d753190a8..7a7bacddc445 100644
--- a/pkgs/by-name/me/meshlab/no-plist.patch
+++ b/pkgs/by-name/me/meshlab/no-plist.patch
@@ -1,9 +1,12 @@
---- src/meshlab/CMakeLists.txt.orig	2025-10-05 23:04:12.786192073 +0200
-+++ src/meshlab/CMakeLists.txt	2025-10-05 23:04:16.379256637 +0200
-@@ -92,9 +92,6 @@
+diff --git a/src/meshlab/CMakeLists.txt b/src/meshlab/CMakeLists.txt
+index 89d9c9316..e9209573e 100644
+--- a/src/meshlab/CMakeLists.txt
++++ b/src/meshlab/CMakeLists.txt
+@@ -91,10 +91,6 @@ if (APPLE)
+ 		MACOSX_BUNDLE_INFO_STRING "MeshLab ${MESHLAB_VERSION}"
  		MACOSX_BUNDLE_COPYRIGHT "Copyright VCG-ISTI-CNR © 2005-2021. All rights reserved."
  		)
- 	
+-	
 -	set_additional_settings_info_plist(
 -		TARGET meshlab
 -		FILE ${MESHLAB_BUILD_DISTRIB_DIR}/meshlab.app/Contents/Info.plist)
diff --git a/pkgs/by-name/me/meshlab/package.nix b/pkgs/by-name/me/meshlab/package.nix
index 9e431b24d75d..2aaff1fc9806 100644
--- a/pkgs/by-name/me/meshlab/package.nix
+++ b/pkgs/by-name/me/meshlab/package.nix
@@ -102,8 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     # ref. https://github.com/cnr-isti-vclab/meshlab/pull/1617
     # merged upstream
     ./1617_cmake-use-system-dependencies-install-exports.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+
     ./no-plist.patch
   ];
 
