From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] wasmtime: use lts & main `variant`s instead of `majorVersion` arg
Date: Thu, 25 Jun 2026 20:22:24 +0000
Message-ID: <535388.patch.8fb3a336256d@nixpkgs.nixlore.dev>
In-Reply-To: <535388@nixpkgs.nixlore.dev>
References: <535388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535388/commits/8fb3a336256d4e791aa857f3fb4314cda26d3429
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous `majorVersion` arg broke nix-update-script when the major
version changed.
---
 pkgs/by-name/wa/wasmtime/package.nix    | 8 ++++----
 pkgs/by-name/wa/wasmtime_36/package.nix | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index a81839519fe9..e33892c355a1 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -10,22 +10,22 @@
   nix-update-script,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
-  majorVersion ? "46",
+  variant ? "main",
 }:
 let
   sources = {
-    "36" = {
+    lts-36 = {
       version = "36.0.11";
       hash = "sha256-rrSI2dSOA8/1CL7JhW0eQ7LaeS5EqTVnyn2HTI+/x20=";
       cargoHash = "sha256-S67/fv7179uDy4PpwycyXSWAknIC/7ZzvzWPOd6MD+8=";
     };
-    "46" = {
+    main = {
       version = "46.0.1";
       hash = "sha256-rPIO+wQSu5KWT/v3Wbjs29p5Aoqpnpb+TwSTT5CRb6U=";
       cargoHash = "sha256-cJD5iq342giBP+YdTem0/nOsMhI7DKRL4iiai5xayv8=";
     };
   };
-  source = sources.${majorVersion};
+  source = sources.${variant};
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasmtime";
diff --git a/pkgs/by-name/wa/wasmtime_36/package.nix b/pkgs/by-name/wa/wasmtime_36/package.nix
index 282b821a7642..31bd67c40308 100644
--- a/pkgs/by-name/wa/wasmtime_36/package.nix
+++ b/pkgs/by-name/wa/wasmtime_36/package.nix
@@ -4,7 +4,7 @@
 }:
 
 # NOTE: LTS Version EOL August 20 2027
-(wasmtime.override { majorVersion = "36"; }).overrideAttrs (old: {
+(wasmtime.override { variant = "lts-36"; }).overrideAttrs (old: {
   __structuredAttrs = true;
 
   passthru = old.passthru // {
