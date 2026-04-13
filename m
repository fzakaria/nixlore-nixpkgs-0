From: "helgereneurholm" <helge@urholm.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: guard preFixup with isLinux to fix darwin evaluation
Date: Mon, 13 Apr 2026 12:07:42 +0000
Message-ID: <509545.patch.657d567a9ebf@nixpkgs.nixlore.dev>
In-Reply-To: <509545@nixpkgs.nixlore.dev>
References: <509545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509545/commits/657d567a9ebf779bf65bb1b2ef58872d92be5505
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 1cbb45d453 added glibc.bin, gawk, gnused and which to the
preFixup PATH without an isLinux guard. On darwin, dontFixup=true
prevents the script from running at build time, but Nix still
evaluates the attribute, triggering glibc's meta.platforms assertion
on aarch64-darwin.

The entire preFixup block is Linux-only: gappsWrapperArgs is set up
by wrapGAppsHook3 (Linux nativeBuildInputs only), the LD_LIBRARY_PATH
and Wayland/Ozone flags are Linux-specific. Guard the whole block
with lib.optionalString and remove the now-redundant inner isLinux
check on LD_LIBRARY_PATH.
---
 pkgs/applications/editors/vscode/generic.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index b2686a9df4e6..308e316733a6 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -346,13 +346,10 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
-    preFixup = ''
+    preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
       gappsWrapperArgs+=(
-          ${
-            # we cannot use runtimeDependencies otherwise libdbusmenu do not work on kde
-            lib.optionalString stdenv.hostPlatform.isLinux
-              "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libdbusmenu ]}"
-          }
+          # we cannot use runtimeDependencies otherwise libdbusmenu do not work on kde
+          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libdbusmenu ]}
         --prefix PATH : ${
           lib.makeBinPath [
             # for moving files to trash
