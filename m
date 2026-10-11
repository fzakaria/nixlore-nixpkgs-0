From: "heki" <186204649+ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] winetricks: add tests for WoW64 detection
Date: Sun, 11 Oct 2026 10:35:42 +0000
Message-ID: <572765.patch.76ad317ed5c1@nixpkgs.nixlore.dev>
In-Reply-To: <572765@nixpkgs.nixlore.dev>
References: <572765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572765/commits/76ad317ed5c127c3a5de923b9e804d2e78eeaab5
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each test runs `winetricks win7` in a fresh 64-bit prefix inside the
build sandbox, then checks that winetricks detected the new WoW64 style
and that the verb set CurrentBuild to 7601. A fresh prefix already
reports Windows 10, hence win7. wineWow64Packages.minimal has no wrapper
around `wine`, wineWow64Packages.full has one.

With the makeWrapper script that wine's *Full variants had before, the
full test fails with "Unknown file arch of .../bin/wine", and the
minimal test still passes.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../emulators/wine/winetricks.nix             | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
index 346b14c453f3..afca7209172c 100644
--- a/pkgs/applications/emulators/wine/winetricks.nix
+++ b/pkgs/applications/emulators/wine/winetricks.nix
@@ -19,6 +19,8 @@
   zenity,
   unrar-free,
   versionCheckHook,
+  runCommand,
+  wineWow64Packages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -75,6 +77,36 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit (finalAttrs.src) updateScript;
+    # winetricks detects the WoW64 style only in 64-bit prefixes, and only
+    # the *Full variants wrap `wine`.
+    tests =
+      let
+        testWith =
+          name: wine:
+          runCommand "winetricks-test-${name}"
+            {
+              nativeBuildInputs = [
+                finalAttrs.finalPackage
+                wine
+              ];
+            }
+            ''
+              export HOME=$TMPDIR/home WINEPREFIX=$TMPDIR/prefix WINEDEBUG=-all
+              export WINEDLLOVERRIDES="mscoree=;mshtml=;winemenubuilder.exe=d"
+              mkdir -p "$HOME"
+              # a fresh prefix already reports Windows 10, so apply win7
+              winetricks win7 2>&1 | tee log
+              grep -F "new wow64 mode" log
+              wine reg query 'HKLM\Software\Microsoft\Windows NT\CurrentVersion' /v CurrentBuild \
+                | tr -d '\r' | grep 7601
+              wineserver -w
+              touch $out
+            '';
+      in
+      lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux") {
+        wow64-minimal = testWith "wow64-minimal" wineWow64Packages.minimal;
+        wow64-full = testWith "wow64-full" wineWow64Packages.full;
+      };
   };
 
   meta = {
