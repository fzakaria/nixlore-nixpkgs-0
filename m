From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] ghostty: 1.2.0 -> 1.2.1
Date: Tue, 07 Oct 2025 17:44:05 +0000
Message-ID: <449581.patch.95cac07e89f1@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/95cac07e89f14575161fd9f0e053b766c4ee926d
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostty/deps.nix    |  6 ++--
 pkgs/by-name/gh/ghostty/package.nix | 46 +++--------------------------
 2 files changed, 7 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/gh/ghostty/deps.nix b/pkgs/by-name/gh/ghostty/deps.nix
index df9f1db94c5c..eee5fe335be8 100644
--- a/pkgs/by-name/gh/ghostty/deps.nix
+++ b/pkgs/by-name/gh/ghostty/deps.nix
@@ -169,11 +169,11 @@ linkFarm name [
     };
   }
   {
-    name = "N-V-__8AANodAwDnyHwhlOv5cVRn2rx_dTvija-wy5YtTw1B";
+    name = "N-V-__8AALIsAwDyo88G5mGJGN2lSVmmFMx4YePfUvp_2o3Y";
     path = fetchZigArtifact {
       name = "iterm2_themes";
-      url = "https://deps.files.ghostty.org/ghostty-themes-20250915-162204-b1fe546.tgz";
-      hash = "sha256-6rKNFpaUvSbvNZ0/+u0h4I/RRaV5V7xIPQ9y7eNVbCA=";
+      url = "https://github.com/mbadolato/iTerm2-Color-Schemes/releases/download/release-20251002-142451-4a5043e/ghostty-themes.tgz";
+      hash = "sha256-GsEWVt4wMzp6+7N5I+QVuhCVJ70cFrdADwUds59AKnw=";
     };
   }
   {
diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index f50a5da721d6..d4271ad2c16d 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -20,10 +20,8 @@
   pandoc,
   pkg-config,
   removeReferencesTo,
-  util-linux,
   versionCheckHook,
   wrapGAppsHook4,
-  writeShellApplication,
   zig_0_14,
 
   # Usually you would override `zig.hook` with this, but we do that internally
@@ -34,49 +32,13 @@
 let
   zig = zig_0_14;
 
-  # HACK:
-  # Work around a Zig bug where embedding a large enough file could crash
-  # the compiler when too many cores are used, which causes Hydra builds to
-  # reliably fail. See these links for more info:
-  #
-  #  * https://github.com/ziglang/zig/issues/25297
-  #  * https://github.com/ziglang/zig/issues/22867
-  #  * https://github.com/ghostty-org/ghostty/discussions/8676
-  #
-  # Note that the `-j` parameter does NOT fix this. It seems like the faulty
-  # intern pool logic always depends on the full amount of available cores
-  # instead of the value of `-j`, so we have to use `taskset` to trick Zig
-  # into thinking it only has access to a limited amount of cores.
-  zigWithLimitedCores = writeShellApplication {
-    name = "zig";
-    passthru = {
-      inherit (zig) version meta;
-    };
-    runtimeInputs = [
-      zig
-      util-linux
-    ];
-    text = ''
-      maxCores=$(nproc)
-      # 32 cores seem to be the upper limit through empiric testing
-      coreLimit=$((maxCores < 32 ? maxCores : 32))
-      # Also take NIX_BUILD_CORES into account so the build respects the `--cores` argument
-      effectiveCores=$((NIX_BUILD_CORES > coreLimit ? coreLimit : NIX_BUILD_CORES))
-      taskset -c "0-$((effectiveCores - 1))" zig "$@"
-    '';
+  zig_hook = zig.hook.overrideAttrs {
+    zig_default_flags = "-Dcpu=baseline -Doptimize=${optimizeLevel} --color off";
   };
-
-  zig_hook =
-    (zig.hook.override {
-      zig = zigWithLimitedCores;
-    }).overrideAttrs
-      {
-        zig_default_flags = "-Dcpu=baseline -Doptimize=${optimizeLevel} --color off";
-      };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ghostty";
-  version = "1.2.0";
+  version = "1.2.1";
 
   outputs = [
     "out"
@@ -90,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ghostty-org";
     repo = "ghostty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z6lndpkEqBwgsjIeZhmVIQ5D7YdQSH/fG6NCY+YWEAo=";
+    hash = "sha256-LIJ8ZzOzpZMwgJOlOE/n6yiJ/mVKHI4pt/1Bm93gbG8=";
   };
 
   deps = callPackage ./deps.nix {
