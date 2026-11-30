From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultimate-doom-builder: 0-unstable-2026-02-01 -> 4348
Date: Mon, 30 Nov 2026 09:26:15 +0000
Message-ID: <595479.patch.e64f3268133e@nixpkgs.nixlore.dev>
In-Reply-To: <595479@nixpkgs.nixlore.dev>
References: <595479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595479/commits/e64f3268133ec3bf73966e404894455dac09de66
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../ul/ultimate-doom-builder/package.nix      | 55 +++++++++++--------
 1 file changed, 33 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
index c699dc45cfd1..e90574b75d89 100644
--- a/pkgs/by-name/ul/ultimate-doom-builder/package.nix
+++ b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
@@ -9,21 +9,29 @@
   libpng,
   libx11,
   libxfixes,
+  llvmPackages,
   makeDesktopItem,
   copyDesktopItems,
-  unstableGitUpdater,
+  nix-update-script,
   autoPatchelfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ultimate-doom-builder";
-  version = "0-unstable-2026-02-01";
+  version = "4348";
 
   src = fetchFromGitHub {
     owner = "UltimateDoomBuilder";
     repo = "UltimateDoomBuilder";
-    rev = "9d7a12b1164dc53964b594395f9d5d825a43ac12";
-    hash = "sha256-FwGfrvF+UrmEw1lvcU4qL9OOP0n/ZmQTsIjQIxRvkmg=";
+    tag = "R${finalAttrs.version}";
+    hash = "sha256-6L8dND/QGK4j5rllO7RyErPDb4x04vAbIZC1BYJME9c=";
+    # The build embeds the commit count and short hash, which upstream reads from git
+    deepClone = true;
+    postFetch = ''
+      git -C "$out" rev-list --count HEAD > "$out/COMMIT_COUNT"
+      git -C "$out" rev-parse --short=7 HEAD > "$out/COMMIT_HASH"
+      rm -rf "$out/.git"
+    '';
   };
 
   nativeBuildInputs = [
@@ -38,25 +46,23 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libx11
     libxfixes
+    # for the bundled elfbsp nodebuilder
+    llvmPackages.libcxx
+    llvmPackages.libunwind
   ];
 
-  postPatch =
-    let
-      gitCommitCount = "4291";
-      gitCommitHash = "9d7a12b";
-    in
-    ''
-      # Replace git-based version generation with static values since .git directory is not available.
-      # The build system runs git commands to get commit count and hash, then uses them in version strings.
-      # We disable the git Exec commands and set static PropertyGroup values instead.
-      for file in Source/Core/BuilderMono.csproj Source/Plugins/BuilderModes/BuilderModesMono.csproj; do
-        # Remove git Exec commands (they would fail without .git directory)
-        sed -i '/<Exec Command="git/,/<\/Exec>/d' "$file"
-        # Replace conditional defaults with static values
-        sed -i 's/>0<\/GitCommitCount>/>${gitCommitCount}<\/GitCommitCount>/g' "$file"
-        sed -i 's/>0<\/GitCommitHash>/>${gitCommitHash}<\/GitCommitHash>/g' "$file"
-      done
-    '';
+  postPatch = ''
+    # Replace git-based version generation with the values written in postFetch, since .git directory is not available.
+    # The build system runs git commands to get commit count and hash, then uses them in version strings.
+    # We disable the git Exec commands and set static PropertyGroup values instead.
+    for file in Source/Core/BuilderMono.csproj Source/Plugins/BuilderModes/BuilderModesMono.csproj; do
+      # Remove git Exec commands (they would fail without .git directory)
+      sed -i '/<Exec Command="git/,/<\/Exec>/d' "$file"
+      # Replace conditional defaults with static values
+      sed -i "s/>0<\/GitCommitCount>/>$(cat COMMIT_COUNT)<\/GitCommitCount>/g" "$file"
+      sed -i "s/>0<\/GitCommitHash>/>$(cat COMMIT_HASH)<\/GitCommitHash>/g" "$file"
+    done
+  '';
 
   buildPhase = ''
     runHook preBuild
@@ -125,7 +131,12 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^R([0-9]+)$"
+    ];
+  };
 
   meta = {
     homepage = "https://github.com/UltimateDoomBuilder/UltimateDoomBuilder";
