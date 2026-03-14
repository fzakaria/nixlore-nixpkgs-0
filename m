From: "Bad3r" <25513724+Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueman: set meta.mainProgram to blueman-manager
Date: Sat, 14 Mar 2026 11:21:02 +0000
Message-ID: <499797.patch.2a3fb1ec554a@nixpkgs.nixlore.dev>
In-Reply-To: <499797@nixpkgs.nixlore.dev>
References: <499797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499797/commits/2a3fb1ec554abf1a74f3a4337d03fc2afb360109
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix lib.getExe and nix run resolving to a nonexistent bin/blueman
fallback by pointing mainProgram at the shipped GUI entrypoint.
---
 pkgs/by-name/bl/blueman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bl/blueman/package.nix b/pkgs/by-name/bl/blueman/package.nix
index c36fb0f5b05e..ade77c4c9872 100644
--- a/pkgs/by-name/bl/blueman/package.nix
+++ b/pkgs/by-name/bl/blueman/package.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/blueman-project/blueman";
     description = "GTK-based Bluetooth Manager";
+    mainProgram = "blueman-manager";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     changelog = "https://github.com/blueman-project/blueman/releases/tag/${version}";
