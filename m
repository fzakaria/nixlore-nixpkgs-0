From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherry-studio: 2.2.5 -> 2.2.6
Date: Thu, 03 Dec 2026 18:13:53 +0000
Message-ID: <597154.patch.55d0f14b9120@nixpkgs.nixlore.dev>
In-Reply-To: <597154@nixpkgs.nixlore.dev>
References: <597154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597154/commits/55d0f14b9120d1fdd6416a649ce7a969012b39a6
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cherry-studio/package.nix     | 25 ++++++++----
 .../ch/cherry-studio/reproducible-build.patch | 38 +++++++++++++++++++
 .../cherry-studio/skip-binary-download.patch  |  2 +-
 3 files changed, 57 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/ch/cherry-studio/reproducible-build.patch

diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
index 32253bbd4d49..1bffe4ea9355 100644
--- a/pkgs/by-name/ch/cherry-studio/package.nix
+++ b/pkgs/by-name/ch/cherry-studio/package.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   git,
   electron_45,
-  nodejs-slim,
+  nodejs-slim_24,
   pnpm_12,
   pnpmConfigHook,
   makeWrapper,
@@ -42,23 +42,28 @@
 
 let
   electron = electron_45;
+  nodejs = nodejs-slim_24;
   pnpm = pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cherry-studio";
-  version = "2.2.5";
+  version = "2.2.6";
 
   src = fetchFromGitHub {
     owner = "CherryHQ";
     repo = "cherry-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lXZdfOVr2A1icpnY32Wd0P+2pXnhQir1eRBFmoERxRE=";
+    hash = "sha256-35/CbftqDMdYsT/pIZmgOXvZ6wnbpWYzKwtSzaqPy/4=";
   };
 
   patches = [
     # Avoid network access and Docker in upstream's packaging hooks. External
     # tools are bundled from nixpkgs, and native addons are built from source.
     ./skip-binary-download.patch
+    # Ensure reproducible builds: drop Rolldown region comments leaking absolute
+    # worker importer paths, avoid PID-suffixed output names and Clang module
+    # caching for the selection panel, and strip Swift helper debug info at link time.
+    ./reproducible-build.patch
   ];
 
   postPatch = ''
@@ -75,12 +80,12 @@ stdenv.mkDerivation (finalAttrs: {
     inherit pnpm;
     nativeBuildInputs = [ git ];
     fetcherVersion = 5;
-    hash = "sha256-+F/dlN1bh6kQL7MH1W9mg8yJD+kSvbkP++Fkbvfi2EI=";
+    hash = "sha256-SFcRhEpxESe3reReeA8Ue0Sa08uXA7g1HqWMS50qBBc=";
   };
 
   nativeBuildInputs = [
-    nodejs-slim
-    (nodejs-slim.python.withPackages (ps: with ps; [ setuptools ]))
+    nodejs
+    (nodejs.python.withPackages (ps: with ps; [ setuptools ]))
     pnpm
     pnpmConfigHook
     makeWrapper
@@ -126,6 +131,12 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-I${lib.getDev libevdev}/include/libevdev-1.0";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Keep unpacked native addons identical before fixupPhase strips them, so the
+    # integrity hashes electron-builder records in app.asar are reproducible.
+    ZERO_AR_DATE = "1";
+    NIX_CFLAGS_LINK = "-Wl,-S";
   };
 
   buildPhase = ''
@@ -136,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     pnpm run postinstall
     node_modules/.bin/electron-vite build
-    node_modules/.bin/electron-vite build --config electron.vite.entries.config.ts
+    pnpm run build:utility-process
 
     bundledBinaries=resources/binaries/${stdenv.hostPlatform.node.platform}-${stdenv.hostPlatform.node.arch}
     mkdir -p "$bundledBinaries"
diff --git a/pkgs/by-name/ch/cherry-studio/reproducible-build.patch b/pkgs/by-name/ch/cherry-studio/reproducible-build.patch
new file mode 100644
index 000000000000..724b8b6c99f7
--- /dev/null
+++ b/pkgs/by-name/ch/cherry-studio/reproducible-build.patch
@@ -0,0 +1,38 @@
+--- a/electron.vite.config.ts
++++ b/electron.vite.config.ts
+@@ -224,6 +224,7 @@
+       },
+       lib: { entry: resolve(__dirname, 'src/main/main.ts') },
+       rolldownOptions: {
++        experimental: { attachDebugInfo: 'none' },
+         output: {
+           manualChunks: (id) => {
+             // conf removes its containing file from require.cache; isolate it so the app entry stays cached.
+--- a/native/selection-panel/build.js
++++ b/native/selection-panel/build.js
+@@ -12,12 +12,13 @@
+ 
+   const destination = path.join(projectRoot, 'resources/binaries', `darwin-${arch}`, 'selection-panel.node')
+   mkdirSync(path.dirname(destination), { recursive: true })
+-  const temporary = `${destination}.${process.pid}.tmp`
++  const temporary = `${destination}.tmp`
+   try {
+     execFileSync(
+       'xcrun',
+       [
+         'clang++',
++        '-fno-modules',
+         '-arch',
+         arch === 'x64' ? 'x86_64' : 'arm64',
+         '-std=c++17',
+--- a/native/system-speech/scripts/build-native.cjs
++++ b/native/system-speech/scripts/build-native.cjs
+@@ -6,7 +6,7 @@
+   const triple = { arm64: 'arm64-apple-macosx13.0', x64: 'x86_64-apple-macosx13.0' }[arch]
+   if (!triple) throw new Error('Unsupported Apple speech helper architecture')
+   const packageRoot = resolve(__dirname, '..')
+-  const args = ['swift', 'build', '--package-path', join(packageRoot, 'native'), '-c', 'release', '--triple', triple]
++  const args = ['swift', 'build', '--package-path', join(packageRoot, 'native'), '-c', 'release', '--triple', triple, '-Xlinker', '-S']
+   const build = spawnSync('xcrun', args, { stdio: 'inherit' })
+   if (build.status !== 0) throw new Error('Apple speech helper compilation failed')
+   const binPath = spawnSync('xcrun', [...args, '--show-bin-path'], { encoding: 'utf8' })
diff --git a/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch b/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch
index c4e24c98d528..0707f2aa15a7 100644
--- a/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch
+++ b/pkgs/by-name/ch/cherry-studio/skip-binary-download.patch
@@ -44,7 +44,7 @@
    const moduleRoot = path.dirname(require.resolve('better-sqlite3/package.json', { paths: [projectRoot] }))
    const sourceBinding = path.join(moduleRoot, 'build/Release/better_sqlite3.node')
    fs.rmSync(sourceBinding, { force: true })
-@@ -226,13 +208,6 @@
+@@ -227,13 +209,6 @@
    buildExternalApp({ platform, arch, packaging: true })
    assertPrebuiltPackages(platform, arch)
 
