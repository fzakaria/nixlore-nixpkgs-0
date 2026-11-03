From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] musicfree-desktop: pin electron to version 43
Date: Tue, 03 Nov 2026 10:38:12 +0000
Message-ID: <582633.patch.455f0b3d8df3@nixpkgs.nixlore.dev>
In-Reply-To: <582633@nixpkgs.nixlore.dev>
References: <582633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582633/commits/455f0b3d8df34420dbd24131974bb88eae7f7218
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails with electron 45.
---
 pkgs/by-name/mu/musicfree-desktop/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/musicfree-desktop/package.nix b/pkgs/by-name/mu/musicfree-desktop/package.nix
index 8bdd114bee47..216d72310078 100644
--- a/pkgs/by-name/mu/musicfree-desktop/package.nix
+++ b/pkgs/by-name/mu/musicfree-desktop/package.nix
@@ -7,7 +7,7 @@
   copyDesktopItems,
   makeWrapper,
   nix-update-script,
-  electron,
+  electron_43,
   python3,
   nodejs,
   vips,
@@ -16,7 +16,9 @@
   xcodebuild,
   zip,
 }:
-
+let
+  electron = electron_43;
+in
 buildNpmPackage (finalAttrs: {
   pname = "musicfree-desktop";
   version = "0.0.8";
