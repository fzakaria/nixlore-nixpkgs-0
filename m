From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] dark-mode-notify: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:36 +0000
Message-ID: <557896.patch.be04f95ba255@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/be04f95ba255c08611688a9e790bf9b9a041c525
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/da/dark-mode-notify/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/da/dark-mode-notify/package.nix b/pkgs/by-name/da/dark-mode-notify/package.nix
index 0b03eee45810..c71283af5933 100644
--- a/pkgs/by-name/da/dark-mode-notify/package.nix
+++ b/pkgs/by-name/da/dark-mode-notify/package.nix
@@ -4,12 +4,9 @@
   stdenv,
   swift,
   swiftpm,
-  swiftPackages,
 }:
 
-# Use the same stdenv, including clang, as Swift itself
-# Fixes build issues, see https://github.com/NixOS/nixpkgs/pull/296082 and https://github.com/NixOS/nixpkgs/issues/295322
-swiftPackages.stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dark-mode-notify";
   version = "0-unstable-2022-07-18";
 
