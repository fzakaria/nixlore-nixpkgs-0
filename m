From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot-mono: allow using dotnet from environment
Date: Mon, 14 Sep 2026 01:01:56 +0000
Message-ID: <563053.patch.fb7ba009b9db@nixpkgs.nixlore.dev>
In-Reply-To: <563053@nixpkgs.nixlore.dev>
References: <563053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563053/commits/fb7ba009b9dbd44ec404c263207c0a4a63d2a6f7
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows users to use a different dotnet version than the default
---
 doc/release-notes/rl-2705.section.md    | 2 +-
 pkgs/development/tools/godot/common.nix | 9 +++++++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 726bae1b482c..8b4437d835f2 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -15,7 +15,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
 
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 21203d65725a..60247f87622f 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -79,6 +79,7 @@
   # https://github.com/godotengine/godot/pull/73504
   withWayland ? stdenv.hostPlatform.isLinux,
   withX11 ? stdenv.hostPlatform.isLinux,
+  useDotnetFromEnv ? false,
   wslay,
   zip,
   zstd,
@@ -833,7 +834,7 @@ let
             installPhase = ''
               runHook preInstall
 
-              mkdir -p "$out"/{bin,libexec,share/applications,nix-support}
+              mkdir -p "$out"/{bin,libexec,share/applications}
 
               cp -d "$unwrapped"/bin/* "$out"/bin/
               ln -s "$unwrapped"/libexec/* "$out"/libexec/
@@ -844,13 +845,17 @@ let
               substituteInPlace "$out/share/applications/org.godotengine.Godot${lib.versions.majorMinor version}${suffix}.desktop" \
                 --replace-fail "Exec=$unwrapped/bin/godot${suffix}" "Exec=$out/bin/godot${suffix}"
               ln -s "$unwrapped"/share/icons $out/share/
+            ''
+            + lib.optionalString (!useDotnetFromEnv) ''
+              mkdir -p "$out"/nix-support
 
               # ensure dotnet hooks get run
               echo "${finalAttrs.dotnet-sdk}" >> "$out"/nix-support/propagated-build-inputs
 
               wrapProgram "$out"/libexec/${binary} \
                 --prefix PATH : "${lib.makeBinPath [ finalAttrs.dotnet-sdk ]}"
-
+            ''
+            + ''
               runHook postInstall
             '';
 
