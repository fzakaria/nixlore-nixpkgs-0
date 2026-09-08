From: "larry" <26318510+larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: keep modules outside the .app on darwin
Date: Tue, 08 Sep 2026 19:18:09 +0000
Message-ID: <561388.patch.173c973dbe19@nixpkgs.nixlore.dev>
In-Reply-To: <561388@nixpkgs.nixlore.dev>
References: <561388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561388/commits/173c973dbe19f440d9e910f166abd104d83e9d1d
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discord's .app carries a notarized Developer ID signature from Discord,
Inc. Its sealed resource envelope covers everything below Contents/, so
extracting the native modules into Contents/Resources/modules
invalidates it. macOS then refuses to launch the app through
LaunchServices, reporting that it is damaged:

  $ codesign --verify --deep --strict Discord.app
  Discord.app: a sealed resource is missing or invalid
  file added: .../Contents/Resources/modules/discord_rpc/index.js
  [...]

Every complaint is a "file added" line naming a file this derivation
puts there. Nothing Discord ships is modified.

Extract them to $out/share/<pname>/modules instead. Nothing reads them
through the bundle: stageModules uses that directory only as the source
for the symlinks it places in the user data directory, which is where
Discord's module loader looks. With it gone, the bundle verifies again
and Gatekeeper accepts the result:

  Discord.app: valid on disk
  Discord.app: satisfies its Designated Requirement
  Discord.app: accepted
  source=Notarized Developer ID
  origin=Developer ID Application: Discord, Inc. (53Q6R32WPB)

Resolves #544338

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/di/discord/darwin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/discord/darwin.nix b/pkgs/by-name/di/discord/darwin.nix
index 50379bfb098e..59eec51f185d 100644
--- a/pkgs/by-name/di/discord/darwin.nix
+++ b/pkgs/by-name/di/discord/darwin.nix
@@ -102,8 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${lib.concatStringsSep "\n" (
       lib.mapAttrsToList (name: src: ''
-        mkdir -p "$out/Applications/${desktopName}.app/Contents/Resources/modules/${name}"
-        extractDistro ${src} "$out/Applications/${desktopName}.app/Contents/Resources/modules/${name}"
+        mkdir -p "$out/share/${pname}/modules/${name}"
+        extractDistro ${src} "$out/share/${pname}/modules/${name}"
       '') moduleSrcs
     )}
 
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     makeWrapper "$out/Applications/${desktopName}.app/Contents/MacOS/${binaryName}" "$out/bin/${binaryName}" \
       ${lib.strings.optionalString disableUpdates "--run ${lib.getExe finalAttrs.disableBreakingUpdates}"} \
-      --run "${finalAttrs.stageModules} \"$out/Applications/${desktopName}.app/Contents/Resources/modules\"" \
+      --run "${finalAttrs.stageModules} \"$out/share/${pname}/modules\"" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
 
     runHook postInstall
