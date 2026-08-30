From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] airdrop-cli: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:29 +0000
Message-ID: <557896.patch.6c20eef73b30@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/6c20eef73b30d66f061c9f98789d9ded98a4fda1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/ai/airdrop-cli/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airdrop-cli/package.nix b/pkgs/by-name/ai/airdrop-cli/package.nix
index 880416260f1b..98cdac894c5f 100644
--- a/pkgs/by-name/ai/airdrop-cli/package.nix
+++ b/pkgs/by-name/ai/airdrop-cli/package.nix
@@ -1,13 +1,12 @@
 {
   lib,
   fetchFromGitHub,
+  stdenv,
   swift,
-  swiftPackages,
   swiftpm,
 }:
 
-# Doesn't build without using the same stdenv (and Clang) to build swift
-swiftPackages.stdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "airdrop-cli";
   version = "0-unstable-2025-07-14";
 
