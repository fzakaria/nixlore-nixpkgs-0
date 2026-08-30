From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] rectangle: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:45 +0000
Message-ID: <557896.patch.ebcc3c55bf3c@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/ebcc3c55bf3c6605da571378fca17b6d9fdff861
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/re/rectangle/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rectangle/package.nix b/pkgs/by-name/re/rectangle/package.nix
index 49a2fbc41be4..1f421204969c 100644
--- a/pkgs/by-name/re/rectangle/package.nix
+++ b/pkgs/by-name/re/rectangle/package.nix
@@ -1,17 +1,16 @@
 {
   lib,
-  swiftPackages,
   fetchFromGitHub,
   darwin,
   actool,
   ibtool,
   makeWrapper,
   nix-update-script,
+  swift,
+  stdenv,
 }:
 
 let
-  inherit (swiftPackages) stdenv swift;
-
   masShortcutSrc = fetchFromGitHub {
     owner = "rxhanson";
     repo = "MASShortcut";
