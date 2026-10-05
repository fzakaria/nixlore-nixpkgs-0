From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] navidrome-unwrapped: remove wrappers, add wrapper to wrapped navidrome
Date: Mon, 05 Oct 2026 23:21:26 +0000
Message-ID: <570661.patch.1e3a4fdb3585@nixpkgs.nixlore.dev>
In-Reply-To: <570661@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661/commits/1e3a4fdb35853505d7a5b82a080317bd201bc6e1
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../na/navidrome-unwrapped/package.nix        |  27 +---
 pkgs/by-name/na/navidrome/package.nix         | 149 +++++-------------
 2 files changed, 48 insertions(+), 128 deletions(-)

diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
index a4a2df9c1ff5..6abcb24e785d 100644
--- a/pkgs/by-name/na/navidrome-unwrapped/package.nix
+++ b/pkgs/by-name/na/navidrome-unwrapped/package.nix
@@ -1,6 +1,5 @@
 {
   buildGo127Module,
-  buildPackages,
   fetchFromGitHub,
   fetchNpmDeps,
   lib,
@@ -8,14 +7,13 @@
   npmHooks,
   pkg-config,
   stdenv,
-  ffmpeg-headless,
   taglib,
   zlib,
   nixosTests,
   nix-update-script,
-  ffmpegSupport ? true,
   versionCheckHook,
-  plugins ? [ ],
+  navidrome,
+  pkgsCross,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -52,8 +50,6 @@ buildGo127Module (finalAttrs: {
     pkg-config
   ];
 
-  runtimeInputs = plugins;
-
   overrideModAttrs = oldAttrs: {
     nativeBuildInputs = lib.filter (drv: drv != npmHooks.npmConfigHook) oldAttrs.nativeBuildInputs;
     preBuild = null;
@@ -87,13 +83,6 @@ buildGo127Module (finalAttrs: {
     make buildjs
   '';
 
-  postInstall = ''
-    mkdir -p $out/share/plugins/
-    ${lib.concatMapStringsSep "\n" (plugin: ''
-      ln -s ${plugin}/share/${plugin.pname}.ndp $out/share/plugins/
-    '') plugins}
-  '';
-
   tags = [
     "netgo"
     "sqlite_fts5"
@@ -102,13 +91,13 @@ buildGo127Module (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  postFixup = lib.optionalString ffmpegSupport ''
-    wrapProgram $out/bin/navidrome \
-      --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
-  '';
-
   passthru = {
-    inherit plugins;
+    withPlugins =
+      f:
+      navidrome.override {
+        navidrome-unwrapped = finalAttrs.finalPackage;
+        wasmPlugins = f pkgsCross.wasi32.navidromePlugins;
+      };
     tests.navidrome = nixosTests.navidrome;
     updateScript = nix-update-script { };
   };
diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index 604b63cc67c1..68a781b11489 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -1,130 +1,61 @@
 {
-  buildGo127Module,
-  buildPackages,
-  fetchFromGitHub,
-  fetchNpmDeps,
   lib,
-  nodejs_24,
-  npmHooks,
-  pkg-config,
-  stdenv,
+  symlinkJoin,
+  makeBinaryWrapper,
+  navidrome-unwrapped,
   ffmpeg-headless,
-  taglib,
-  zlib,
-  nixosTests,
-  nix-update-script,
   ffmpegSupport ? true,
-  versionCheckHook,
-  plugins ? [ ],
+  plugins ? null,
+  wasmPlugins ? [ ],
 }:
-
-buildGo127Module (finalAttrs: {
-  pname = "navidrome";
-  version = "0.64.2";
-
-  src = fetchFromGitHub {
-    owner = "navidrome";
-    repo = "navidrome";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-6667wi23YSPdF/LL5k7VmYEAM5rxQYjqlvAtg5vJzj4=";
-  };
-
-  patches = [
-    # remove once version > 0.64.2
-    ./6221.patch
+assert lib.warnIf (plugins != null)
+  "navidrome's 'plugins' input has been deprecated. Please use `navidrome.withPlugins (p: [ p.audiomuseai ])` to select plugins"
+  true;
+symlinkJoin (finalAttrs: {
+  inherit (navidrome-unwrapped) version meta;
+  pname = navidrome-unwrapped.pname + "-wrapped";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Create a bash associated array between
+  # the bundle names and the path to the derivation output.
+  wasm_plugins = lib.listToAttrs (
+    lib.map (p: {
+      name = p.bundleName or p.pname;
+      value = p.outPath;
+    }) wasmPlugins
+  );
+
+  paths = [
+    navidrome-unwrapped
   ];
 
-  vendorHash = "sha256-/3NhF/OHDxWrciN5GdROiO1yhjjdm5F5ntW7h6tzFGc=";
-
-  npmRoot = "ui";
-
-  npmDeps = fetchNpmDeps {
-    inherit (finalAttrs) src;
-    sourceRoot = "${finalAttrs.src.name}/ui";
-    hash = "sha256-uRF9cf6HZE0gyCvGTEZ520d2gMsxmccEYLJBgc47pMg=";
-  };
-
   nativeBuildInputs = [
-    buildPackages.makeWrapper
-    nodejs_24
-    npmHooks.npmConfigHook
-    pkg-config
+    makeBinaryWrapper
   ];
 
-  runtimeInputs = plugins;
-
-  overrideModAttrs = oldAttrs: {
-    nativeBuildInputs = lib.filter (drv: drv != npmHooks.npmConfigHook) oldAttrs.nativeBuildInputs;
-    preBuild = null;
-  };
+  postBuild = ''
 
-  buildInputs = [
-    taglib
-    zlib
-  ];
+    for name in "''${!wasm_plugins[@]}"; do
+      # Only create the plugins dir if there is a plugin
+      mkdir -p "$out/share/plugins"
 
-  excludedPackages = [
-    "plugins"
-  ];
-
-  ldflags = [
-    "-X github.com/navidrome/navidrome/consts.gitSha=${finalAttrs.src.rev}"
-    "-X github.com/navidrome/navidrome/consts.gitTag=v${finalAttrs.version}"
-  ];
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    CGO_CFLAGS = toString [ "-Wno-return-local-addr" ];
-  };
-
-  postPatch = ''
-    patchShebangs ui/bin/update-workbox.sh
-  '';
-
-  preBuild = ''
-    make buildjs
-  '';
-
-  postInstall = ''
-    mkdir -p $out/share/plugins/
-    ${lib.concatMapStringsSep "\n" (plugin: ''
-      find ${plugin}/share/ \
+      find "''${wasm_plugins["$name"]}" \
         -type f \
         -name "*.ndp" \
-        -exec ln -s {} $out/share/plugins/${plugin.bundleName or plugin.pname}.ndp \;
-    '') plugins}
-  '';
-
-  tags = [
-    "netgo"
-    "sqlite_fts5"
-  ];
+        -exec ln -s {} "$out/share/plugins/$name.ndp" \;
+    done
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  postFixup = lib.optionalString ffmpegSupport ''
-    wrapProgram $out/bin/navidrome \
+    makeWrapper ${lib.getExe navidrome-unwrapped} "$out/bin/navidrome" \
       --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
   '';
 
   passthru = {
-    inherit plugins;
-    tests.navidrome = nixosTests.navidrome;
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Music Server and Streamer compatible with Subsonic/Airsonic";
-    mainProgram = "navidrome";
-    homepage = "https://www.navidrome.org/";
-    license = lib.licenses.gpl3Only;
-    sourceProvenance = with lib.sourceTypes; [ fromSource ];
-    maintainers = with lib.maintainers; [
-      aciceri
-      tebriel
-      RossSmyth
-    ];
-    # Broken on Darwin: sandbox-exec: pattern serialization length exceeds maximum (NixOS/nix#4119)
-    broken = stdenv.hostPlatform.isDarwin;
+    inherit (navidrome-unwrapped) withPlugins;
+    tests = {
+      unwrapped = navidrome-unwrapped.withPlugins (p: [ p.audiomuseai ]);
+      wrapped = finalAttrs.finalPackage.withPlugins (p: [ p.audiomuseai ]);
+    };
   };
 })
