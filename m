From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] cargo-binstall: build with rustc 1.89
Date: Sun, 26 Oct 2025 15:54:14 +0000
Message-ID: <455917.patch.dfc5946b5d4b@nixpkgs.nixlore.dev>
In-Reply-To: <455917@nixpkgs.nixlore.dev>
References: <455917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455917/commits/dfc5946b5d4be6fc382085eae5c787e7c5fb23b9
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fs-lock@0.1.11 requires rustc 1.89.0
home@0.5.12 requires rustc 1.88

Not-cherry-picked-because: rustPlatform on master already defaults to rustc 1.89
---
 pkgs/by-name/ca/cargo-binstall/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
index 649658dc8d7a..6adcef2f7258 100644
--- a/pkgs/by-name/ca/cargo-binstall/package.nix
+++ b/pkgs/by-name/ca/cargo-binstall/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPlatform,
+  rustPackages_1_89,
   fetchFromGitHub,
   pkg-config,
   bzip2,
@@ -8,7 +8,10 @@
   zstd,
 }:
 
-rustPlatform.buildRustPackage rec {
+# error: rustc 1.86.0 is not supported by the following packages:
+#   fs-lock@0.1.11 requires rustc 1.89.0
+#   home@0.5.12 requires rustc 1.88
+rustPackages_1_89.rustPlatform.buildRustPackage rec {
   pname = "cargo-binstall";
   version = "1.15.9";
 
