From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cc-switch-cli: fix flaky daily-buckets test via upstream patch
Date: Mon, 07 Dec 2026 18:46:16 +0000
Message-ID: <598884.patch.9bb8cddd5e09@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884/commits/9bb8cddd5e096e750628378b525c4a52083c5f43
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test inserts a yesterday row at now - 26h, which lands on
today - 2 when run between 00:00 and 02:00 local time. Replace the
skip with the upstream fix anchoring usage bucket rows to local day
boundaries (SaladDay/cc-switch-cli#611).
---
 pkgs/by-name/cc/cc-switch-cli/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
index 210c6abd9240..651aa7790dc7 100644
--- a/pkgs/by-name/cc/cc-switch-cli/package.nix
+++ b/pkgs/by-name/cc/cc-switch-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch2,
   versionCheckHook,
   stdenv,
   installShellFiles,
@@ -27,6 +28,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-2shi1FVCTmVY/9oJuXWj9QX/ATGG9Fs4T1TmNLMgb8o=";
 
+  patches = [
+    (fetchpatch2 {
+      # not yet merged, fixed a flaky test
+      # https://github.com/SaladDay/cc-switch-cli/pull/611
+      name = "cc-switch-cli-anchor-usage-bucket-rows-to-local-day-boundaries.patch";
+      url = "https://github.com/SaladDay/cc-switch-cli/commit/85656940f59998adfcc334c4f574a49a0708a119.patch?full_index=1";
+      relative = "src-tauri";
+      hash = "sha256-XBAZ6F/dgJPIeLtNgV/VV83R4BDqZMDF5G3QG+0hwHE=";
+    })
+  ];
+
   nativeBuildInputs = [
     installShellFiles
     pkg-config
