From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fallout-ce: add darwin support
Date: Wed, 02 Dec 2026 06:20:13 +0000
Message-ID: <596445.patch.dbb19920bed1@nixpkgs.nixlore.dev>
In-Reply-To: <596445@nixpkgs.nixlore.dev>
References: <596445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596445/commits/dbb19920bed1adb359efa55ecb82f6385b6dc98f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fa/fallout-ce/package.nix | 37 ++++++++++++++++++++++----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
index f78478764167..b331047b974d 100644
--- a/pkgs/by-name/fa/fallout-ce/package.nix
+++ b/pkgs/by-name/fa/fallout-ce/package.nix
@@ -39,7 +39,7 @@ let
       exit $fault;
     fi
 
-    exec @out@/libexec/fallout-ce "$@"
+    exec "@game@" "$@"
   '';
 in
 
@@ -66,21 +66,48 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ SDL2 ];
 
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # upstream defaults to a universal binary for macOS 10.11
+    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+    (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" stdenv.hostPlatform.darwinMinVersion)
+  ];
+
   hardeningDisable = [ "format" ];
 
   postPatch = ''
     substituteInPlace third_party/fpattern/CMakeLists.txt \
       --replace-fail "FetchContent_Populate" "#FetchContent_Populate" \
       --replace-fail "\''${fpattern_SOURCE_DIR}" "${fpattern}/include"
+  ''
+  # use SDL2 from nixpkgs, and stay in the launcher's data directory instead of
+  # changing to the one containing the .app, which is in the read-only store
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_subdirectory("third_party/sdl2")' 'find_package(SDL2 REQUIRED)'
+    substituteInPlace src/plib/gnw/winmain.cc \
+      --replace-fail "chdir(basePath);" ""
   '';
 
   installPhase = ''
     runHook preInstall
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     install -D fallout-ce $out/libexec/fallout-ce
     install -D ${launcher} $out/bin/fallout-ce
-    substituteInPlace $out/bin/fallout-ce --subst-var out
-
+    substituteInPlace $out/bin/fallout-ce --subst-var-by game "$out/libexec/fallout-ce"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications $out/bin
+    cp -r "Fallout Community Edition.app" $out/Applications/
+
+    # the bundle starts the launcher, so that it also works from Finder
+    macos="$out/Applications/Fallout Community Edition.app/Contents/MacOS"
+    mv "$macos/Fallout Community Edition" "$macos/fallout-ce"
+    install ${launcher} "$macos/Fallout Community Edition"
+    substituteInPlace "$macos/Fallout Community Edition" --subst-var-by game "$macos/fallout-ce"
+    ln -s "$macos/Fallout Community Edition" $out/bin/fallout-ce
+  ''
+  + ''
     runHook postInstall
   '';
 
@@ -95,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/alexbatalov/fallout1-ce";
     license = lib.licenses.sustainableUse;
     maintainers = with lib.maintainers; [ hughobrien ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "fallout-ce";
   };
 })
