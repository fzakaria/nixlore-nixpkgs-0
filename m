From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] super-productivity: bugfix electron 37 is required
Date: Thu, 18 Dec 2025 16:13:35 +0000
Message-ID: <472091.patch.7c63dc478704@nixpkgs.nixlore.dev>
In-Reply-To: <472091@nixpkgs.nixlore.dev>
References: <472091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472091/commits/7c63dc478704ea5aa244fb0a977bdec5a5133a92
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b94b630c864bd686928cb6f41cfcd0a6cb9f2333)
---
 pkgs/by-name/su/super-productivity/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 3bd462d69b7b..01ed8c2ca2e6 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -1,7 +1,7 @@
 {
   buildNpmPackage,
   copyDesktopItems,
-  electron,
+  electron_37,
   fetchFromGitHub,
   lib,
   makeDesktopItem,
@@ -11,7 +11,9 @@
   rsync,
   stdenv,
 }:
-
+let
+  electron = electron_37;
+in
 buildNpmPackage rec {
   pname = "super-productivity";
   version = "16.3.0";
