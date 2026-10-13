From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gleam: build against `rustPackages_1_98`
Date: Tue, 13 Oct 2026 17:53:50 +0000
Message-ID: <573704.patch.0c35b950b466@nixpkgs.nixlore.dev>
In-Reply-To: <573704@nixpkgs.nixlore.dev>
References: <573704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573704/commits/0c35b950b4664358583b9b0814fb519b6ca3b577
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is part of the backport to fix [CVE-2026-103061](https://tracker.security.nixos.org/suggestions/by-id/51725)
in the `release-26.05` branch and is needed to get
`gleam` to build successfully.
---
 pkgs/by-name/gl/gleam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 6b13d0c75c91..43bc591a2a1d 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  rustPlatform,
+  rustPackages_1_98,
 
   fetchFromGitHub,
   git,
@@ -15,7 +15,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_98.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gleam";
   version = "1.19.2";
 
