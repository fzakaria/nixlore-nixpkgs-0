From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fallout2-ce: add darwin support
Date: Wed, 02 Dec 2026 06:20:14 +0000
Message-ID: <596445.patch.1c9b4ad60fae@nixpkgs.nixlore.dev>
In-Reply-To: <596445@nixpkgs.nixlore.dev>
References: <596445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596445/commits/1c9b4ad60fae5bb81d8c32749c5e334cf0f24f6d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fa/fallout2-ce/package.nix | 38 +++++++++++++++++++++----
 1 file changed, 33 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fa/fallout2-ce/package.nix b/pkgs/by-name/fa/fallout2-ce/package.nix
index befcd331fa73..2e1858af0965 100644
--- a/pkgs/by-name/fa/fallout2-ce/package.nix
+++ b/pkgs/by-name/fa/fallout2-ce/package.nix
@@ -40,7 +40,7 @@ let
       exit $fault;
     fi
 
-    exec @out@/libexec/fallout2-ce "$@"
+    exec "@game@" "$@"
   '';
 in
 
@@ -70,21 +70,49 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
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
+  # use SDL2 and zlib from nixpkgs, and stay in the launcher's data directory instead
+  # of changing to the one containing the .app, which is in the read-only store
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_subdirectory("third_party/zlib")' 'find_package(ZLIB REQUIRED)' \
+      --replace-fail 'add_subdirectory("third_party/sdl2")' 'find_package(SDL2 REQUIRED)'
+    substituteInPlace src/win32.cc \
+      --replace-fail "chdir(basePath);" ""
   '';
 
   installPhase = ''
     runHook preInstall
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     install -D fallout2-ce $out/libexec/fallout2-ce
     install -D ${launcher} $out/bin/fallout2-ce
-    substituteInPlace $out/bin/fallout2-ce --subst-var out
-
+    substituteInPlace $out/bin/fallout2-ce --subst-var-by game "$out/libexec/fallout2-ce"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications $out/bin
+    cp -r "Fallout II Community Edition.app" $out/Applications/
+
+    # the bundle starts the launcher, so that it also works from Finder
+    macos="$out/Applications/Fallout II Community Edition.app/Contents/MacOS"
+    mv "$macos/Fallout II Community Edition" "$macos/fallout2-ce"
+    install ${launcher} "$macos/Fallout II Community Edition"
+    substituteInPlace "$macos/Fallout II Community Edition" --subst-var-by game "$macos/fallout2-ce"
+    ln -s "$macos/Fallout II Community Edition" $out/bin/fallout2-ce
+  ''
+  + ''
     runHook postInstall
   '';
 
@@ -99,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/alexbatalov/fallout2-ce";
     license = lib.licenses.sustainableUse;
     maintainers = with lib.maintainers; [ hughobrien ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "fallout2-ce";
   };
 })
