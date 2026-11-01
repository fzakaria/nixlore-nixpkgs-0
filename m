From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] cargo-binstall: use rustPackages_1_98.rustPlatform
Date: Sun, 01 Nov 2026 20:10:48 +0000
Message-ID: <581907.patch.385db042ac3a@nixpkgs.nixlore.dev>
In-Reply-To: <581907@nixpkgs.nixlore.dev>
References: <581907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581907/commits/385db042ac3a2123d3c42149106ddb2d1c7cb0d7
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs rustc>=1.96.1; might as well use the latest.

Not-cherry-picked-because: the default is fine on unstable
---
 pkgs/by-name/ca/cargo-binstall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
index ed39bdac7723..d94fb544f0cd 100644
--- a/pkgs/by-name/ca/cargo-binstall/package.nix
+++ b/pkgs/by-name/ca/cargo-binstall/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPlatform,
+  rustPackages_1_98,
   fetchFromGitHub,
   pkg-config,
   bzip2,
@@ -9,7 +9,7 @@
   versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_98.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-binstall";
   version = "1.26.2";
 
