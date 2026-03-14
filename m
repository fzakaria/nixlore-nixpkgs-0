From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] steam,steam-unwrapped: fix review feedback
Date: Sat, 14 Mar 2026 20:40:25 +0000
Message-ID: <499915.patch.778ea4af9227@nixpkgs.nixlore.dev>
In-Reply-To: <499915@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915/commits/778ea4af92278a425b3ce18c4fc41c636ff1d36a
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore the top-level steam override interface used by in-tree callers and make the Darwin install check validate the current host architecture instead of hard-coding arm64.
---
 pkgs/by-name/st/steam-unwrapped/darwin.nix |  5 ++++-
 pkgs/by-name/st/steam/darwin.nix           |  1 +
 pkgs/by-name/st/steam/package.nix          | 10 ++++++++--
 3 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steam-unwrapped/darwin.nix b/pkgs/by-name/st/steam-unwrapped/darwin.nix
index 5e9e12d75891..d96fc4edb9f1 100644
--- a/pkgs/by-name/st/steam-unwrapped/darwin.nix
+++ b/pkgs/by-name/st/steam-unwrapped/darwin.nix
@@ -14,6 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   bootstrapVersion = "6.1";
   clientVersion = "1773426488";
+  expectedArch = if stdenvNoCC.hostPlatform.isAarch64 then "arm64" else "x86_64";
   version = "${finalAttrs.bootstrapVersion}-${finalAttrs.clientVersion}";
 
   srcFile = "appdmg_osx.zip.984652b88a9737e3f4e77c656d9ffa67d5042c2c";
@@ -62,7 +63,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     test -x "$out/bin/steam"
     test -f "$out/Applications/Steam.app/Contents/MacOS/steam_osx"
 
-    ${file}/bin/file "$out/Applications/Steam.app/Contents/MacOS/steam_osx" | grep -F "arm64"
+    file_output="$(${file}/bin/file "$out/Applications/Steam.app/Contents/MacOS/steam_osx")"
+    printf '%s\n' "$file_output" | grep -F "Mach-O"
+    printf '%s\n' "$file_output" | grep -F "${finalAttrs.expectedArch}"
 
     test "$(${xcbuild}/bin/PlistBuddy -c 'Print :CFBundleVersion' "$out/Applications/Steam.app/Contents/Info.plist" | tr -d '"')" = "${finalAttrs.bootstrapVersion}"
     test -z "$(find "$out/Applications/Steam.app" -name '._*' -print -quit)"
diff --git a/pkgs/by-name/st/steam/darwin.nix b/pkgs/by-name/st/steam/darwin.nix
index e46c05bfe427..677c055b1a7f 100644
--- a/pkgs/by-name/st/steam/darwin.nix
+++ b/pkgs/by-name/st/steam/darwin.nix
@@ -1,6 +1,7 @@
 {
   steam-unwrapped,
   stdenvNoCC,
+  ...
 }:
 
 stdenvNoCC.mkDerivation {
diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 65ee361da35c..71caecc4fead 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -2,6 +2,12 @@
   callPackage,
   stdenv,
   ...
-}:
+}@args:
 
-callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) { }
+let
+  extraArgs = builtins.removeAttrs args [
+    "callPackage"
+    "stdenv"
+  ];
+in
+callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) extraArgs
