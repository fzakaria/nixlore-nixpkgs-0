From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoup_3: drop patches incorporated in 3.6.6
Date: Wed, 25 Feb 2026 05:26:55 +0000
Message-ID: <493918.patch.fa666582c559@nixpkgs.nixlore.dev>
In-Reply-To: <493918@nixpkgs.nixlore.dev>
References: <493918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493918/commits/fa666582c559f2ba5c7dcd3b10c15e2ec69d6c10
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package currently fails to build during the patch application step
as it includes patches that were incorporated into libsoup 3.6.6. These
patches were introduced in #468891 and #489681. Since they are now part
of a regular release, we thus drop these patches.

The List of commits where these changes are present can be seen at
https://gitlab.gnome.org/GNOME/libsoup/-/compare/3.6.5...3.6.6.
---
 pkgs/development/libraries/libsoup/3.x.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
index 7147c118426f..81a11f4cc0da 100644
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ b/pkgs/development/libraries/libsoup/3.x.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchurl,
-  fetchpatch,
   glib,
   meson,
   ninja,
@@ -38,19 +37,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-Ue0K4G+dWkD0Af9Fni5fZS+aUQt3MOE1nuZtFNSHJ0A=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "soup-init-use-libdl-instead-of-gmodule-in-soup2_is_loaded.patch";
-      url = "https://gitlab.gnome.org/GNOME/libsoup/-/commit/2316e56a5502ac4c41ef4ff56a3266e680aca129.patch";
-      hash = "sha256-6TOM6sygVPpBWjTNgFG37JFbJDl0t2f9Iwidvh/isa4=";
-    })
-    (fetchpatch {
-      name = "CVE-2025-11021.patch";
-      url = "https://gitlab.gnome.org/GNOME/libsoup/-/commit/9e1a427d2f047439d0320defe1593e6352595788.patch";
-      hash = "sha256-08WiDnqg4//y8uPhIcV6svWdpRo27FmW+6DHy4OEZk8=";
-    })
-  ];
-
   depsBuildBuild = [
     pkg-config
   ];
