From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_07/18]_mpv:_support_vapoursynth_=E2=89=A5_74?=
Date: Wed, 07 Oct 2026 07:01:00 +0000
Message-ID: <571200.patch.d3ed0da12c7b@nixpkgs.nixlore.dev>
In-Reply-To: <571200@nixpkgs.nixlore.dev>
References: <571200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571200/commits/d3ed0da12c7b9664622445c683496756bc898a51
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 16 +++---
 pkgs/by-name/mp/mpv/package.nix           | 63 +++++++++++------------
 2 files changed, 39 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index be1b21676f77..7ee9b374293f 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -48,12 +48,12 @@
   pipewire,
   pkg-config,
   python3,
+  python3Packages,
   rubberband,
   shaderc, # instead of spirv-cross
   stdenv,
   swift,
   testers,
-  vapoursynth,
   vulkan-headers,
   vulkan-loader,
   wayland,
@@ -128,6 +128,11 @@ stdenv.mkDerivation (finalAttrs: {
       mv mpv_identify mpv_identify.sh
       popd
     ''
+    # Fix location of vapoursynth libvsscript.so
+    ''
+      substituteInPlace video/filter/vf_vapoursynth.c --replace-fail libvsscript.so \
+        '${python3Packages.vapoursynth}/${python3.sitePackages}/vapoursynth/libvsscript.so'
+    ''
   ];
 
   mesonFlags = [
@@ -200,7 +205,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals sdl2Support [ SDL2 ]
   ++ lib.optionals sixelSupport [ libsixel ]
   ++ lib.optionals vaapiSupport [ libva ]
-  ++ lib.optionals vapoursynthSupport [ vapoursynth ]
+  ++ lib.optionals vapoursynthSupport [ python3Packages.vapoursynth ]
   ++ lib.optionals vdpauSupport [ libvdpau ]
   ++ lib.optionals vulkanSupport [
     shaderc
@@ -280,14 +285,11 @@ stdenv.mkDerivation (finalAttrs: {
       # The wrapper consults luaEnv and lua.version
       luaEnv
       lua
-      # In the wrapper, we want to reference vapoursynth which has the `python3`
-      # passthru attribute (which has the `sitePrefix` attribute). This way we'll
-      # be sure that in the wrapper we'll use the same python3.sitePrefix used to
-      # build vapoursynth.
       vapoursynthSupport
-      vapoursynth
       ;
 
+    inherit (python3Packages) vapoursynth;
+
     tests = {
       inherit (nixosTests) mpv;
 
diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
index e78418bec345..f6de1dc5ee78 100644
--- a/pkgs/by-name/mp/mpv/package.nix
+++ b/pkgs/by-name/mp/mpv/package.nix
@@ -27,14 +27,9 @@
 }:
 
 let
-  binPath = lib.makeBinPath (
-    [
-      mpv-unwrapped.luaEnv
-    ]
-    ++ lib.optionals mpv-unwrapped.vapoursynthSupport [
-      mpv-unwrapped.vapoursynth.python3
-    ]
-  );
+  binPath = lib.makeBinPath [
+    mpv-unwrapped.luaEnv
+  ];
 
   # With some tools, we want to prioritize tools that are in PATH. For example, users may want
   # to quickly expose a newer version of yt-dlp through the nix shell because it needs to be
@@ -57,12 +52,6 @@ let
       ";"
       "${mpv-unwrapped.luaEnv}/share/lua/${mpv-unwrapped.lua.luaversion}/?.lua"
     ]
-    ++ lib.optionals mpv-unwrapped.vapoursynthSupport [
-      "--prefix"
-      "PYTHONPATH"
-      ":"
-      "${mpv-unwrapped.vapoursynth}/${mpv-unwrapped.vapoursynth.python3.sitePackages}"
-    ]
     ++ lib.optionals (binPath != "") [
       "--prefix"
       "PATH"
@@ -135,26 +124,34 @@ symlinkJoin {
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  passthru.unwrapped = mpv-unwrapped;
+  passthru = {
+    unwrapped = mpv-unwrapped;
 
-  passthru.tests.mpv-scripts-should-not-collide = buildEnv {
-    name = "mpv-scripts-env";
-    paths = lib.pipe mpvScripts [
-      # filters "throw" aliases
-      (lib.filterAttrs (key: script: (builtins.tryEval (lib.isDerivation script)).success))
-      # filters "override" "overrideDerivation" "recurseForDerivations"
-      (lib.filterAttrs (key: script: lib.isDerivation script))
-      # filters mpv scripts that opt out of this check
-      (lib.filterAttrs (key: script: !(script.passthru.dontCollideCheck or false)))
-      # replaces unfree and meta.broken scripts with decent placeholders
-      (lib.mapAttrsToList (
-        key: script:
-        if (builtins.tryEval script.outPath).success then
-          script
-        else
-          writeTextDir "share/mpv/scripts/${script.scriptName}" "placeholder of ${script.name}"
-      ))
-    ];
+    tests.mpv-scripts-should-not-collide = buildEnv {
+      name = "mpv-scripts-env";
+      paths = lib.pipe mpvScripts [
+        # filters "throw" aliases
+        (lib.filterAttrs (key: script: (builtins.tryEval (lib.isDerivation script)).success))
+        # filters "override" "overrideDerivation" "recurseForDerivations"
+        (lib.filterAttrs (key: script: lib.isDerivation script))
+        # filters mpv scripts that opt out of this check
+        (lib.filterAttrs (key: script: !(script.passthru.dontCollideCheck or false)))
+        # replaces unfree and meta.broken scripts with decent placeholders
+        (lib.mapAttrsToList (
+          key: script:
+          if (builtins.tryEval script.outPath).success then
+            script
+          else
+            writeTextDir "share/mpv/scripts/${script.scriptName}" "placeholder of ${script.name}"
+        ))
+      ];
+    };
+  }
+  // lib.optionalAttrs mpv-unwrapped.vapoursynthSupport {
+    # Make mpv a python package, so it can be added to
+    # python3.withPackages to link vapoursynth plugins
+    pythonModule = mpv-unwrapped.vapoursynth.pythonModule;
+    requiredPythonModules = [ mpv-unwrapped.vapoursynth ];
   };
 
   postBuild = ''
