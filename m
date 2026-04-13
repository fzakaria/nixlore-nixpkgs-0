From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vaultwarden: 1.35.4 -> 1.35.6
Date: Mon, 13 Apr 2026 12:03:31 +0000
Message-ID: <509542.patch.a78fef6468d6@nixpkgs.nixlore.dev>
In-Reply-To: <509542@nixpkgs.nixlore.dev>
References: <509542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509542/commits/a78fef6468d6a4eb03325d063954c5b1230c92b0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dani-garcia/vaultwarden/compare/1.35.4...1.35.6

Changelog: https://github.com/dani-garcia/vaultwarden/releases/tag/1.35.6
(cherry picked from commit f21739e2f9925d0c023238a6619e98a821aa3aae)
---
 pkgs/by-name/va/vaultwarden/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/va/vaultwarden/package.nix b/pkgs/by-name/va/vaultwarden/package.nix
index 066dda183d66..2d5e3c6fe0a3 100644
--- a/pkgs/by-name/va/vaultwarden/package.nix
+++ b/pkgs/by-name/va/vaultwarden/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   callPackage,
-  rustPlatform,
+  rustPackages_1_94,
   fetchFromGitHub,
   nixosTests,
   pkg-config,
@@ -17,18 +17,18 @@ let
   webvault = callPackage ./webvault.nix { };
 in
 
-rustPlatform.buildRustPackage rec {
+rustPackages_1_94.rustPlatform.buildRustPackage rec {
   pname = "vaultwarden";
-  version = "1.35.4";
+  version = "1.35.6";
 
   src = fetchFromGitHub {
     owner = "dani-garcia";
     repo = "vaultwarden";
     tag = version;
-    hash = "sha256-NphgKTlyVsH42TEGU8unhL798jTQMkS5JyNckKhk8YM=";
+    hash = "sha256-Q5D/tDE7rC9/iIaD0WlGr2AaoCdAEJQs++8uOdYgRXo=";
   };
 
-  cargoHash = "sha256-PkFxHhFrdVB/hfSoT6j87K4IEknl+ZO1omGHrXBWEMg=";
+  cargoHash = "sha256-LSmzR3X04i2dmPwj1ivPm/YeNtxGhfwsEXG93iVvhrI=";
 
   # used for "Server Installed" version in admin panel
   env.VW_VERSION = version;
