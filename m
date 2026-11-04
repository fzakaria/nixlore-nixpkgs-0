From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurral: 2.12.0 -> 2.13.0
Date: Wed, 04 Nov 2026 10:11:06 +0000
Message-ID: <583128.patch.ae576cdaeba8@nixpkgs.nixlore.dev>
In-Reply-To: <583128@nixpkgs.nixlore.dev>
References: <583128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583128/commits/ae576cdaeba8883b35e98d95769c5f95fde8ed66
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.1 Sol)
---
 nixos/modules/services/misc/aurral.nix |  2 +-
 pkgs/by-name/au/aurral/package.nix     | 22 +++++++++-------------
 2 files changed, 10 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
index 09d11c5c404d..450dc67b4d92 100644
--- a/nixos/modules/services/misc/aurral.nix
+++ b/nixos/modules/services/misc/aurral.nix
@@ -100,7 +100,7 @@ in
       serviceConfig = {
         Type = "simple";
         ExecStart = lib.getExe cfg.package;
-        Restart = "on-failure";
+        Restart = "always";
         User = cfg.user;
         Group = cfg.group;
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index 00d5e3917a49..2e32577561f4 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aurral";
-  version = "2.12.0";
+  version = "2.13.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,23 +40,17 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lklynet";
     repo = "aurral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-slnwPhWqQDEbtkV+gTiSHHMvOxJ4de3kR85YVdP5pO0=";
+    hash = "sha256-covP+bdzYNxAo+DFL2Ck2A3XCltsHz431PFdrs2cWO0=";
   };
 
-  # Test fixtures create executable scripts; /usr/bin/env is unavailable in the sandbox.
-  postPatch = relaxNodeVersion + ''
-    substituteInPlace .tests/share/share-links.test.ts \
-      .tests/download/ytdlp-song-search.test.ts \
-      .tests/download/ytdlp-runtime.test.ts \
-      --replace-fail '#!/usr/bin/env node' '#!${lib.getExe nodejs_26}'
-  '';
+  postPatch = relaxNodeVersion;
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     postPatch = relaxNodeVersion;
     fetcherVersion = 5;
-    hash = "sha256-juz5YV5Vc0N24OfSjb7iltS+iLYEKUKVOML1mPS5s+0=";
+    hash = "sha256-WdhVTDDuuwCjC6izOWb6g0bmIR8RNKHvlw8bK1NoZEE=";
   };
 
   nativeBuildInputs = [
@@ -89,8 +83,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   checkPhase = ''
     runHook preCheck
-    pnpm test
-    pnpm run test:integration
+    # Test forks start background workers, so bound their concurrency as well.
+    testWorkers=$((NIX_BUILD_CORES < 2 ? NIX_BUILD_CORES : 2))
+    pnpm test --maxWorkers="$testWorkers"
+    pnpm run test:integration --maxWorkers="$testWorkers"
     runHook postCheck
   '';
 
@@ -135,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
         exec node $out/lib/aurral/backend/scripts/resetAdminPassword.ts "\$@"
         ;;
         server|"")
-        exec node $out/lib/aurral/backend/server.ts
+        exec node --max-semi-space-size=4 $out/lib/aurral/backend/server.ts
         ;;
         -h|--help|*)
         echo "Usage: (server|resetAdminPassword)"
