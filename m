From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] u-root: use buildGoModule
Date: Fri, 13 Feb 2026 15:48:26 +0000
Message-ID: <490142.patch.953851b3a44c@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142/commits/953851b3a44c28bad637ee9913cd0a1752b0e408
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/u-/u-root-cmds/package.nix |  1 -
 pkgs/by-name/u-/u-root/package.nix      | 21 +++++++++++++--------
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/u-/u-root-cmds/package.nix b/pkgs/by-name/u-/u-root-cmds/package.nix
index bb6ff312d832..946f0ffe1b6e 100644
--- a/pkgs/by-name/u-/u-root-cmds/package.nix
+++ b/pkgs/by-name/u-/u-root-cmds/package.nix
@@ -181,7 +181,6 @@ u-root.overrideAttrs (prevAttrs: {
     "cmds/exp/watch"
     "cmds/exp/zbi"
     "cmds/exp/zimage"
-    "cmds/extra/tsort"
     "cmds/fwtools/flash"
     "cmds/fwtools/spidev"
   ];
diff --git a/pkgs/by-name/u-/u-root/package.nix b/pkgs/by-name/u-/u-root/package.nix
index 3526ae04a38d..88558bc4834c 100644
--- a/pkgs/by-name/u-/u-root/package.nix
+++ b/pkgs/by-name/u-/u-root/package.nix
@@ -1,30 +1,35 @@
 {
   lib,
-  # Build fails with Go 1.25, with the following error:
-  # 'vendor/golang.org/x/tools/internal/tokeninternal/tokeninternal.go:64:9: invalid array length -delta * delta (constant -256 of type int64)'
-  # Wait for upstream to update their vendored dependencies before unpinning.
-  buildGo124Module,
+  buildGoModule,
   fetchFromGitHub,
   coreutils,
   bash,
   nix-update-script,
+  fetchpatch,
 
   linuxManualConfig,
   fetchurl,
   linux_latest,
 }:
 
-buildGo124Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "u-root";
-  version = "0.15.0";
+  version = "0.15.0-unstable-2026-02-12";
 
   src = fetchFromGitHub {
     owner = "u-root";
     repo = "u-root";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-8B2H3AwGo9friveBk4bijOph9bSSNR7PPKJYEuywgm4=";
+    rev = "0f23b8374acf4f00b457c69c13c3fe73dd5bab86";
+    hash = "sha256-RwEegwzBpw0r0fPyNhB35hyaAcqSt8dUmYf2N5WrpQQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/u-root/u-root/commit/aeeb2aafd6a35416d5941b496e44a94594021424.patch";
+      hash = "sha256-h+b/s9NkreQfFWezEup1DpQjfyiJpHQGTD/RyKmkF8s=";
+    })
+  ];
+
   vendorHash = null;
 
   subPackages = [ "." ];
