From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcs: 5.42.0 -> 5.63.0
Date: Sun, 22 Nov 2026 21:55:59 +0000
Message-ID: <591872.patch.7c38553d4ace@nixpkgs.nixlore.dev>
In-Reply-To: <591872@nixpkgs.nixlore.dev>
References: <591872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591872/commits/7c38553d4ace2de9e4c6959b8f7add77aa205dd6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gc/gcs/package.nix | 79 ++++++++++++++++++---------------
 1 file changed, 42 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index 8d953d47bf4d..39ab1c951dc6 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -4,68 +4,75 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
-  pkg-config,
   libGL,
   libx11,
-  libxcursor,
-  libxrandr,
-  libxinerama,
-  libxi,
-  libxxf86vm,
-  mupdf,
-  fontconfig,
-  freetype,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "gcs";
-  version = "5.42.0";
+  version = "5.63.0";
 
   src = fetchFromGitHub {
     owner = "richardwilkes";
     repo = "gcs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eCWMaO1iv917aHcdln2B10oCSbmzpXvQIF/luztHwRc=";
+    hash = "sha256-j6L6OOw+QLWUwVkoU1LAF225jd9M8XNKQ92WZfCXm/U=";
   };
 
-  modPostBuild = ''
-    chmod +w vendor/github.com/richardwilkes/pdf
-    sed -i 's|-lmupdf[^ ]* |-lmupdf |g' vendor/github.com/richardwilkes/pdf/pdf.go
-  '';
-
-  vendorHash = "sha256-pbt4zNbFYTXKVe9D70Lg3XVsjadnUIuPwbbV1CJNLc8=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    mupdf
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libGL
-    libx11
-    libxcursor
-    libxrandr
-    libxinerama
-    libxi
-    libxxf86vm
-    fontconfig
-    freetype
-  ];
+  vendorHash = "sha256-Hneg5/Map+r7F//yxGnwOdmZ1YW/QkqiXZAzR4I81XE=";
 
   # flags are based on https://github.com/richardwilkes/gcs/blob/master/build.sh
   flags = [ "-a" ];
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/richardwilkes/toolbox/cmdline.AppVersion=${finalAttrs.version}"
+    "-X github.com/richardwilkes/toolbox/v2/xos.AppVersion=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags =
+    let
+      skippedTests = [
+        # Scan the whole tree, including vendor/
+        "TestGoSourcesHaveCopyrightHeader"
+        "TestNoOrphanedGeneratedFiles"
+        # Writes a stand-in hdiutil script with a /usr/bin/env shebang
+        "TestExtractArchivesMountsDMG"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # FSEventStreamStart fails in the sandbox
+        "TestLibrarySetPathAfterWatchFailsRestartsWatch"
+        "TestLibrarySetPathWatchesAFolderHoldingAnotherLibrary"
+        "TestLibraryWatchOutlivesTheWatchOfALibraryWithinIt"
+        "TestLibraryWatchReportsPathsAsTheLibraryNamesThem"
+        "TestRenameFolderMovesItsLibrariesAheadOfAWalk"
+        "TestStopWatchesWithinReportsFoldersJustLetGoOf"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
   installPhase = ''
     runHook preInstall
     install -Dm755 $GOPATH/bin/gcs -t $out/bin
     runHook postInstall
   '';
 
+  # Loaded at runtime
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf $out/bin/gcs \
+      --add-rpath ${
+        lib.makeLibraryPath [
+          libGL
+          libx11
+        ]
+      }
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -76,7 +83,5 @@ buildGoModule (finalAttrs: {
     mainProgram = "gcs";
     maintainers = with lib.maintainers; [ tomasajt ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    # incompatible vendor/github.com/richardwilkes/unison/internal/skia/libskia_linux.a
-    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
   };
 })
