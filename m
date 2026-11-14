From: "Hongri Cui" <hongri.cui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: install only the host OS's optional dependencies
Date: Sat, 14 Nov 2026 05:35:20 +0000
Message-ID: <587973.patch.4be993faed5a@nixpkgs.nixlore.dev>
In-Reply-To: <587973@nixpkgs.nixlore.dev>
References: <587973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587973/commits/4be993faed5aaf2abdd3e1911b2cbe70e8cb347f
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"--os=*" makes the node_modules fixed-output derivation carry the prebuilts of
every platform. At 2.4.1 that is 4,387,748,112 B on Linux (the Darwin binaries
plus win32/android/freebsd/aix/...) and 4,962,823,536 B on Darwin, both over
Hydra's ~4 GiB output limit, so neither reaches the binary cache
(NixOS/nixpkgs#585600). The two earlier rounds of trimming (#483037, #549498)
fixed the same problem in the same way.

Keep every CPU variant, so the output stays byte-identical across architectures
of one OS and one outputHash per OS still covers all of them. Nothing needs the
other platforms' prebuilts: the CLI compiles for the host and opencode-desktop
packages host-only (electron-builder --dir, dist/mac-* on Darwin). Cross builds
use the same host-OS value: --cpu="*" already carries the target's prebuilts,
outputHash throws for anything that is neither Linux nor Darwin, and there is no
darwin cross target in nixpkgs, so the old "*" branch could only ever have been
checked against the wrong hash.

The Windows executables the installPhase drops do not come from --os:
electron-winstaller and @electron/windows-sign vendor them in their tarballs, so
the deletion stays and its comment now says where they come from.

x86_64-linux: node_modules narSize 4,387,748,112 -> 2,662,690,680 B; opencode
and opencode-desktop build, opencode passes its version check.
aarch64-darwin: narSize 4,962,823,536 -> 2,089,647,408 B; built on a Mac,
opencode and opencode-desktop build, opencode passes its version check.

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: pi 1.6.0 (opencode-go/deepseek-v4.1-flash)
---
 pkgs/by-name/op/opencode/package.nix | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index a400da3d8fa4..3f6387842edd 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -18,6 +18,18 @@
 let
   node_modules =
     finalAttrs:
+    let
+      # opencode runs on Linux and Darwin only (see meta.platforms), but
+      # "--os=*" installs every other platform's prebuilts as well: 1.61 GiB of
+      # them on Linux (Darwin binaries plus win32/android/freebsd/aix/...) and
+      # 2.68 GiB on Darwin at 2.4.1. That is what put the 2.2.6 output over
+      # Hydra's ~4 GiB limit, which is why it reached no binary cache at all
+      # (NixOS/nixpkgs#585600). Every CPU variant is still installed, so the
+      # output stays byte-identical across architectures of one OS and the
+      # per-OS outputHash below still covers all of them; a cross build of
+      # either OS gets the target's prebuilts from --cpu="*" too.
+      installOs = if stdenv.hostPlatform.isDarwin then "darwin" else "linux";
+    in
     stdenv.mkDerivation {
       pname = "${finalAttrs.pname}-node_modules";
       inherit (finalAttrs) version src;
@@ -50,7 +62,7 @@ let
           --frozen-lockfile \
           --ignore-scripts \
           --no-progress \
-          --os="*"
+          --os="${installOs}"
 
         bun --bun ./nix/scripts/canonicalize-node-modules.ts
         bun --bun ./nix/scripts/normalize-bun-binaries.ts
@@ -64,11 +76,12 @@ let
         mkdir -p $out
         find . -type d -name node_modules -exec cp -R --parents {} $out \;
 
-        # opencode targets only Linux and Darwin (see meta.platforms), so the
-        # Windows executables that "bun install --os=*" fetches are never
-        # executed. Dropping them keeps the output reproducible on hosts whose
+        # electron-winstaller and @electron/windows-sign vendor Windows
+        # executables in their tarballs, so --os does not drop them. opencode
+        # targets Linux and Darwin only (see meta.platforms) and never executes
+        # them, so dropping them keeps the output reproducible on hosts whose
         # security endpoint agents scan the store, and removes the vulnerable
-        # bundled 7za.exe that will be quarantined.
+        # 7z-*.exe that will be quarantined.
         find $out -type f -name '*.exe' -delete
 
         runHook postInstall
@@ -79,9 +92,9 @@ let
 
       outputHash =
         if stdenv.hostPlatform.isLinux then
-          "sha256-4PJINKZ1f5syNHT3xGezCX78GECIiCgKZG8BXm0Ethw="
+          "sha256-6YbmA85jk5ag43cukmb+XNTEmxijyXZQ6SA8fFNa9Ks="
         else if stdenv.hostPlatform.isDarwin then
-          "sha256-nhJXzJ6Q8UNz10goMO2qwRxRl+72qzndacuL4WJNgNQ="
+          "sha256-mQv7N7CZvutyXspDj1pfQi2PDFb0Shq4veRDyr34orA="
         else
           throw "Unsupported platform";
       outputHashMode = "recursive";
