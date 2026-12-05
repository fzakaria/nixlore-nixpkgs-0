From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.82.2 -> 0.83.1
Date: Sat, 05 Dec 2026 15:15:16 +0000
Message-ID: <567324.r6203845813@nixpkgs.nixlore.dev>
In-Reply-To: <567324@nixpkgs.nixlore.dev>
References: <567324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567324#pullrequestreview-6203845813
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

More changes. Please first rebase off master, then apply this diff. And also please squash the update commits.

``` patch
diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
index c24d880b0c13..fff788e36589 100644
--- a/pkgs/by-name/do/dosbox-staging/package.nix
+++ b/pkgs/by-name/do/dosbox-staging/package.nix
@@ -1,36 +1,30 @@
 {
   lib,
+  stdenv,
+  fetchFromGitHub,
   SDL2,
   SDL2_image,
   alsa-lib,
   asio,
   cmake,
-  fetchFromGitHub,
   fluidsynth,
-  gitUpdater,
-  glib,
   gtest,
   iir1,
   libGL,
-  libGLU,
-  libjack2,
   libmt32emu,
   libogg,
   libpng,
-  libpulseaudio,
   libslirp,
-  libsndfile,
   libtiff,
   libwebp,
   libx11,
   libxi,
-  makeWrapper,
+  nix-update-script,
   nuked-sc55-clap,
   opusfile,
   pkg-config,
   speexdsp,
-  stdenv,
-  testers,
+  versionCheckHook,
   zlib-ng,
   withNukedSc55 ? lib.meta.availableOn stdenv.hostPlatform nuked-sc55-clap,
 }:
@@ -38,20 +32,38 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "dosbox-staging";
   version = "0.83.1";
-  shortRev = "15cff04";
+
+  __structuredAttrs = true;
+  strictDeps = true;

   src = fetchFromGitHub {
     owner = "dosbox-staging";
     repo = "dosbox-staging";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U5IxgihLQzO/qwUZyFQZV/OTJ1qkyzJxAFWIi4Iu1wk=";
+    hash = "sha256-fTtNg6NSmsFTozmDKuvX0PnAT3b49DRMQh/XFJx6aFU=";
+    leaveDotGit = true;
+
+    postFetch = ''
+      git -C $out rev-parse --short=5 HEAD > $out/COMMIT
+      rm -rf $out/.git
+    '';
   };

-  strictDeps = true;
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(BUILD_GIT_HASH "?")' "set(BUILD_GIT_HASH \"$(cat COMMIT)\")"
+
+    substituteInPlace src/network/ethernet_slirp.cpp \
+      --replace-fail '"libslirp.so.0"' '"${lib.getLib libslirp}/lib/libslirp.so.0"'
+  '';

   nativeBuildInputs = [
     cmake
-    makeWrapper
     pkg-config
   ];

@@ -60,81 +72,64 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_image
     asio
     fluidsynth
-    glib
-    gtest
     iir1
     libGL
-    libGLU
-    libjack2
     libmt32emu
     libogg
     libpng
-    libpulseaudio
-    libslirp
-    libsndfile
-    libtiff
-    libwebp
-    libx11
-    libxi
     opusfile
     speexdsp
     zlib-ng
+    libtiff
+    libwebp
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
-
-  outputs = [
-    "out"
-    "man"
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libx11
+    libxi
   ];

   cmakeFlags = [
     (lib.cmakeBool "USE_SYSTEM_LIBS" true)
+    (lib.cmakeBool "OPT_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "OPT_XINPUT" stdenv.hostPlatform.isLinux)
   ];

-  env.NIX_CFLAGS_COMPILE = toString [
-    "-I${lib.getInclude SDL2}/include/SDL2"
-  ];
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getInclude SDL2}/include/SDL2";

-  # git rev-parse doesn't work, so manually set the hash
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "BUILD_GIT_HASH \"?\"" "BUILD_GIT_HASH \"${
-        builtins.substring 0 5 finalAttrs.shortRev
-      }\""
-  '';
+  doCheck = true;

-  # Rename binary, add a wrapper, and copy manual to avoid conflict with
-  # original dosbox. Doing it this way allows us to work with frontends and
-  # launchers that expect the binary to be named dosbox, but get out of the way
-  # of vanilla dosbox if the user desires to install that as well.
-  postFixup = ''
-    mv $out/bin/dosbox $out/bin/dosbox-staging
-    makeWrapper $out/bin/dosbox-staging $out/bin/dosbox
-    mv $out/share/dosbox-staging/resources/* $out/share/dosbox-staging/
+  checkInputs = [
+    gtest
+  ];

-    pushd $man/share/man/man1/
-    ln -s dosbox.1.gz dosbox-staging.1.gz
-    popd
+  postInstall = ''
+    mv $out/share/dosbox-staging/resources/* $out/share/dosbox-staging/
+    rmdir $out/share/dosbox-staging/resources
+    ln -s dosbox $out/bin/dosbox-staging
+    ln -s dosbox.1 $man/share/man/man1/dosbox-staging.1
+    substituteInPlace $out/share/applications/org.dosbox_staging.dosbox_staging.desktop \
+      --replace-fail "Exec=dosbox" "Exec=dosbox-staging"
   ''
   + lib.optionalString withNukedSc55 ''
     mkdir -p $out/share/dosbox-staging/plugins
     ln -s ${nuked-sc55-clap}/lib/clap/Nuked-SC55.clap $out/share/dosbox-staging/plugins/
   '';

-  passthru = {
-    tests = {
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-        command = "dosbox --version";
-      };
-    };
-    updateScript = gitUpdater {
-      rev-prefix = "v";
-    };
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
   };

   meta = {
-    homepage = "https://dosbox-staging.github.io/";
     description = "Modernized DOS emulator; DOSBox fork";
     longDescription = ''
       DOSBox Staging is an attempt to revitalize DOSBox's development
@@ -142,11 +137,15 @@ stdenv.mkDerivation (finalAttrs: {
       existing DOSBox codebase while leveraging modern development tools and
       practices.
     '';
+    homepage = "https://dosbox-staging.github.io/";
+    changelog = "https://github.com/dosbox-staging/dosbox-staging/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       Zaechus
+      keenanweaver
     ];
     platforms = lib.platforms.unix;
+    mainProgram = "dosbox-staging";
     priority = 101;
   };
 })
```
