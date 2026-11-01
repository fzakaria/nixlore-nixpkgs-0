From: "Ketan Vijayvargiya" <vijayvar@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ersatztv{,-next}: add passthru.tests
Date: Sun, 01 Nov 2026 02:03:53 +0000
Message-ID: <581614.patch.9aa8693006d2@nixpkgs.nixlore.dev>
In-Reply-To: <581614@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614/commits/9aa8693006d2e5d6ae7b17a66d31321d6d0f061f
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both packages are covered by nixosTests.ersatztv, which checks that ErsatzTV
finds the Next engine and that ersatztv-next serves a channel on its own.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/er/ersatztv-next/package.nix | 2 ++
 pkgs/by-name/er/ersatztv/package.nix      | 6 +++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/er/ersatztv-next/package.nix b/pkgs/by-name/er/ersatztv-next/package.nix
index 1202e32a99d1..186d27300831 100644
--- a/pkgs/by-name/er/ersatztv-next/package.nix
+++ b/pkgs/by-name/er/ersatztv-next/package.nix
@@ -12,6 +12,7 @@
   ocl-icd,
   vulkan-loader,
   nix-update-script,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -65,6 +66,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     runtimeDeps = [ ffmpeg ];
     updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) ersatztv; };
   };
 
   meta = {
diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index 2cf9bcf8022b..2251874020e2 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -7,6 +7,7 @@
   bash,
   ffmpeg,
   which,
+  nixosTests,
 }:
 
 buildDotnetModule rec {
@@ -56,7 +57,10 @@ buildDotnetModule rec {
     "${ersatztv-next}/bin"
   ];
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    tests = { inherit (nixosTests) ersatztv; };
+  };
 
   meta = {
     description = "Stream custom live channels using your own media";
