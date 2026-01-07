From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce4-i3-workspaces-plugin: Fix build with GCC 15
Date: Wed, 07 Jan 2026 14:55:34 +0000
Message-ID: <477761.patch.c052816e5221@nixpkgs.nixlore.dev>
In-Reply-To: <477761@nixpkgs.nixlore.dev>
References: <477761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477761/commits/c052816e5221f2cd4d2d368bfa6a5d5f0689e128
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/denesb/xfce4-i3-workspaces-plugin/compare/1.4.2...d7c2d978e736a5e07f96142a31fac3bb7d0806b4

Fixes #477621.
---
 pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix b/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix
index cffdb404c097..958c431eae21 100644
--- a/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix
@@ -13,15 +13,16 @@
   i3ipc-glib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xfce4-i3-workspaces-plugin";
-  version = "1.4.2";
+  version = "1.4.2-unstable-2025-05-28";
 
   src = fetchFromGitHub {
     owner = "denesb";
     repo = "xfce4-i3-workspaces-plugin";
-    rev = version;
-    sha256 = "sha256-CKpofupoJhe5IORJgij6gOGotB+dGkUDtTUdon8/JdE=";
+    # Fix build with GCC 15.
+    rev = "d7c2d978e736a5e07f96142a31fac3bb7d0806b4";
+    hash = "sha256-9xr9uoXjriVmFmotsaM/wVAaJA/k5Dl/SWsPo4skV2E=";
   };
 
   nativeBuildInputs = [
