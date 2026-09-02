From: "William Fish" <william.michael.fish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forte: use RPATH for libmpv
Date: Wed, 02 Sep 2026 15:07:03 +0000
Message-ID: <559180.patch.9a0c7294221c@nixpkgs.nixlore.dev>
In-Reply-To: <559180@nixpkgs.nixlore.dev>
References: <559180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559180/commits/9a0c7294221cc6ff43e81afce783f0861523db2e
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set shared linker flags for the application and Go test executables,
restore the dlopen-only RPATH after Linux fixups, and replace the Darwin
wrapper chain with a direct app executable and CLI symlink.

Verified all 15 Go test packages on x86_64-linux and aarch64-darwin,
installed startup without loader variables, and nixpkgs-review.

Issue: No ticket/issue
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/fo/forte/package.nix | 32 +++++++++----------------------
 1 file changed, 9 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/fo/forte/package.nix b/pkgs/by-name/fo/forte/package.nix
index f897069b5b34..9cf3c6b6c59b 100644
--- a/pkgs/by-name/fo/forte/package.nix
+++ b/pkgs/by-name/fo/forte/package.nix
@@ -5,7 +5,6 @@
   buildNpmPackage,
   fetchFromGitHub,
   pkg-config,
-  makeWrapper,
   wrapGAppsHook4,
   imagemagick,
   desktop-file-utils,
@@ -111,6 +110,9 @@ buildGoModule (
       "-s"
       "-w"
       "-X main.version=${finalAttrs.version}"
+      # go-mpv dlopens libmpv in both the application and Go test executables.
+      "-linkmode=external"
+      "-extldflags=-Wl,-rpath,${lib.makeLibraryPath [ mpv ]}"
     ];
 
     subPackages = [ "." ];
@@ -126,17 +128,8 @@ buildGoModule (
     checkFlags = [
       "-tags=nocgo"
     ];
-    # go-mpv (nocgo/purego) dlopens libmpv at package init. Linux uses
-    # LD_LIBRARY_PATH; Darwin dyld ignores that and needs DYLD_LIBRARY_PATH.
-    preCheck = ''
-      export LD_LIBRARY_PATH="${lib.makeLibraryPath [ mpv ]}:''${LD_LIBRARY_PATH-}"
-      export DYLD_LIBRARY_PATH="${lib.makeLibraryPath [ mpv ]}:''${DYLD_LIBRARY_PATH-}"
-      export DYLD_FALLBACK_LIBRARY_PATH="${lib.makeLibraryPath [ mpv ]}:''${DYLD_FALLBACK_LIBRARY_PATH-}"
-    '';
-
     nativeBuildInputs = [
       pkg-config
-      makeWrapper
       removeReferencesTo
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -233,25 +226,18 @@ buildGoModule (
         </dict>
         </plist>
         PLIST
-        cp $out/bin/forte "$appDir/Contents/MacOS/forte-bin"
-        chmod +x "$appDir/Contents/MacOS/forte-bin"
-        makeWrapper "$appDir/Contents/MacOS/forte-bin" "$appDir/Contents/MacOS/forte" \
-          --prefix DYLD_LIBRARY_PATH : "${lib.makeLibraryPath [ mpv ]}"
-        rm -f $out/bin/forte || true
-        makeWrapper "$appDir/Contents/MacOS/forte" "$out/bin/forte" \
-          --prefix DYLD_LIBRARY_PATH : "${lib.makeLibraryPath [ mpv ]}"
+        mv $out/bin/forte "$appDir/Contents/MacOS/forte"
+        ln -s "$appDir/Contents/MacOS/forte" $out/bin/forte
       ''}
     '';
 
-    preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-      gappsWrapperArgs+=(
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ mpv ]}"
-      )
-    '';
-
     # modernc/sqlite and similar embed toolchain paths; nixpkgs forbids Go in $out.
     postFixup = ''
       find "$out" -type f -exec remove-references-to -t ${go} '{}' +
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      # RPATH shrinking removes libmpv because it is only loaded via dlopen.
+      patchelf --add-rpath "${lib.makeLibraryPath [ mpv ]}" "$out/bin/.forte-wrapped"
     '';
 
     nativeInstallCheckInputs = [ versionCheckHook ];
