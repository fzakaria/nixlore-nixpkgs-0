From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] teams-for-linux: use electron_45
Date: Mon, 16 Nov 2026 14:53:59 +0000
Message-ID: <589054.patch.9a0690b3e7e5@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/9a0690b3e7e5447ca9b34b359c9379186a329cb6
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream 2.32.1 pins Electron 45.3.2, and its fix for the crash when
stopping a screen share (IsmaelMartinez/teams-for-linux#3213) is the
Electron 45 upgrade itself. Building against electron_44 would ship the
new version without that fix.
---
 pkgs/by-name/te/teams-for-linux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index c8bdb5346e6f..825862395eee 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   alsa-utils,
   copyDesktopItems,
-  electron_44,
+  electron_45,
   libicns,
   makeDesktopItem,
   makeWrapper,
@@ -15,7 +15,7 @@
 }:
 
 let
-  electron = electron_44;
+  electron = electron_45;
 in
 buildNpmPackage rec {
   pname = "teams-for-linux";
