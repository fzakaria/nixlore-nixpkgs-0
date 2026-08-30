From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] alt-tab-macos: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:32 +0000
Message-ID: <557896.patch.18bb266cd8c0@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/18bb266cd8c0265d06fe854632ea98003e3a334e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/al/alt-tab-macos/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index 00fa011ba859..720cf73741e4 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -1,17 +1,16 @@
 {
   lib,
-  swiftPackages,
   fetchFromGitHub,
   actool,
   lld,
+  stdenv,
+  swift,
   makeWrapper,
   nix-update-script,
   rcodesign,
 }:
 
 let
-  inherit (swiftPackages) stdenv swift;
-
   toPlist = lib.generators.toPlist { escape = true; };
   deploymentTarget = "14.0";
   sdkVersion = "26.0";
