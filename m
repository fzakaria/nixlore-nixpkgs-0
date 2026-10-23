From: "Bet4" <0xbet4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] athas: 0.7.2 -> 0.17.0
Date: Fri, 23 Oct 2026 07:17:38 +0000
Message-ID: <577692.patch.e618572d3f28@nixpkgs.nixlore.dev>
In-Reply-To: <577692@nixpkgs.nixlore.dev>
References: <577692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577692/commits/e618572d3f2814ef92839be25b557591a58f3b8c
X-GitHub-Login: bet4it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Build from source using cargo-tauri and bun instead of wrapping the upstream prebuilt binary.
- Athas uses WebKitGTK on Linux via Tauri (wry), not Chromium/CEF.
- Add node_modules FOD for offline frontend build.
- Update passthru.updateScript to support updating node_modules subpackage.

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/at/athas/package.nix | 251 ++++++++++++++----------------
 1 file changed, 121 insertions(+), 130 deletions(-)

diff --git a/pkgs/by-name/at/athas/package.nix b/pkgs/by-name/at/athas/package.nix
index 13dbbbd3d8ac..411ab06a089f 100644
--- a/pkgs/by-name/at/athas/package.nix
+++ b/pkgs/by-name/at/athas/package.nix
@@ -1,160 +1,151 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  makeWrapper,
-  wrapGAppsHook3,
+  fetchFromGitHub,
   nix-update-script,
-  glib,
-  gtk3,
-  gdk-pixbuf,
-  cairo,
-  pango,
-  atk,
-  at-spi2-core,
-  nss,
-  nspr,
-  dbus,
-  cups,
-  expat,
-  zlib,
-  xz,
-  alsa-lib,
-  libxkbcommon,
-  libgbm,
-  mesa,
-  libGL,
-  libdrm,
-  fontconfig,
-  freetype,
-  systemdLibs,
-  libx11,
-  libxcb,
-  libxcomposite,
-  libxdamage,
-  libxext,
-  libxfixes,
-  libxrandr,
-  libxrender,
-  libxcursor,
-  libxi,
-  libxtst,
-  libxscrnsaver,
-  libxshmfence,
+  rustPlatform,
+  cargo-tauri,
+  bun,
+  nodejs,
+  writableTmpDirAsHomeHook,
+  pkg-config,
+  wrapGAppsHook4,
+  jq,
+  glib-networking,
+  libayatana-appindicator,
+  libgit2,
+  openssl,
+  webkitgtk_4_1,
+  zstd,
 }:
 
-let
-  # Prebuilt Linux release tarballs published by upstream. Athas bundles a
-  # CEF/Chromium runtime, so building from source in nixpkgs is impractical;
-  # the release artifacts are wrapped instead.
-  sources = {
-    x86_64-linux = {
-      arch = "x86_64";
-      hash = "sha256-0E+N59njEy3n3QAnUTBTH3p5fELFEnt/caBAOshiT+Y=";
-    };
-    aarch64-linux = {
-      arch = "aarch64";
-      hash = "sha256-kRGg6rWkB6xE+y8K8qn9xouAklixSHODOXc1bPdGcXE=";
-    };
-  };
-
-  source =
-    sources.${stdenv.hostPlatform.system}
-      or (throw "athas: unsupported system ${stdenv.hostPlatform.system}");
-
-  runtimeLibs = [
-    glib
-    gtk3
-    gdk-pixbuf
-    cairo
-    pango
-    atk
-    at-spi2-core
-    nss
-    nspr
-    dbus
-    cups
-    expat
-    zlib
-    xz
-    alsa-lib
-    libxkbcommon
-    libgbm
-    mesa
-    libGL
-    libdrm
-    fontconfig
-    freetype
-    systemdLibs
-    libx11
-    libxcb
-    libxcomposite
-    libxdamage
-    libxext
-    libxfixes
-    libxrandr
-    libxrender
-    libxcursor
-    libxi
-    libxtst
-    libxscrnsaver
-    libxshmfence
-  ];
-in
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "athas";
-  version = "0.7.2";
+  version = "0.17.0";
 
-  src = fetchurl {
-    url = "https://github.com/athasdev/athas/releases/download/v${finalAttrs.version}/Athas_${finalAttrs.version}_linux-${source.arch}.tar.gz";
-    inherit (source) hash;
+  src = fetchFromGitHub {
+    owner = "athasdev";
+    repo = "athas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YZB5yOu1VrCILUYlxWOYfvOGzmlZu6R6/V8zwfKFF0g=";
   };
 
-  sourceRoot = "athas.app";
+  buildAndTestSubdir = "src-tauri";
+
+  cargoHash = "sha256-8aBp2JtfpS7P1x7av1cq88BuYunZ7BjMHnBZLUJ9sNA=";
+
+  doCheck = false;
 
-  strictDeps = true;
   __structuredAttrs = true;
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-    wrapGAppsHook3
-  ];
+  node_modules = stdenv.mkDerivation {
+    pname = "${finalAttrs.pname}-node_modules";
+    inherit (finalAttrs) version src;
+
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
+    nativeBuildInputs = [
+      bun
+      nodejs
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+      bun install \
+        --backend=copyfile \
+        --cpu="*" \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --os="*"
 
-  buildInputs = runtimeLibs;
+      runHook postBuild
+    '';
 
-  dontWrapGApps = true;
+    installPhase = ''
+      runHook preInstall
 
-  # chrome-sandbox needs a setuid bit that the Nix store cannot provide; the
-  # launcher runs with --no-sandbox, so Vulkan is disabled and skipped during
-  # autoPatchelf too.
-  autoPatchelfIgnoreMissingDeps = [ "libvulkan.so.1" ];
+      mkdir -p $out
+      find . -type d -name node_modules -exec cp -R --parents {} $out \;
 
-  installPhase = ''
-    runHook preInstall
+      # Remove Windows executables fetched by --os="*"
+      find $out -type f -name '*.exe' -delete
 
-    mkdir -p $out/libexec $out/lib $out/share
-    cp -r libexec/. $out/libexec/
-    cp -r lib/. $out/lib/
-    cp -r share/. $out/share/
+      runHook postInstall
+    '';
 
-    makeWrapper $out/libexec/athas $out/bin/athas \
-      --add-flags "--no-sandbox --ozone-platform=x11 --disable-vulkan --disable-features=Vulkan" \
-      --prefix LD_LIBRARY_PATH : "$out/libexec:${lib.makeLibraryPath runtimeLibs}" \
-      "''${gappsWrapperArgs[@]}"
+    dontFixup = true;
+    outputHash = "sha256-jplT9Y1ra4fS97HFbruai03MD77aP6Uimgm2rDLht+M=";
+    outputHashMode = "recursive";
+  };
+
+  postPatch = ''
+    cp -R ${finalAttrs.node_modules}/. .
+    find . -type d -name node_modules -exec chmod -R u+rw {} \;
+    find . -path "*/node_modules/.bin" -type d -exec chmod -R u+x {} \;
+    patchShebangs .
+
+    # Disable updater artifact generation in cargo-tauri build
+    jq '.bundle.createUpdaterArtifacts = false' src-tauri/tauri.conf.json > src-tauri/tauri.conf.json.tmp
+    mv src-tauri/tauri.conf.json.tmp src-tauri/tauri.conf.json
+
+    # Fix libayatana-appindicator path
+    libappindicatorSys=$(find $cargoDepsCopy -path '*/libappindicator-sys-*/src/lib.rs' -print -quit)
+    substituteInPlace "$libappindicatorSys" \
+      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+  '';
+
+  postInstall = ''
+    # Disable in-app updater; updates are handled by Nix
+    touch "$out/bin/managed-by-package-manager"
+  '';
 
-    runHook postInstall
+  # Tauri runs beforeBuildCommand (`vp build`) via plain sh, so
+  # node_modules/.bin must be on PATH for the vite-plus CLI to resolve.
+  preBuild = ''
+    export PATH="$PWD/node_modules/.bin:$PATH"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    bun
+    nodejs
+    writableTmpDirAsHomeHook
+    pkg-config
+    wrapGAppsHook4
+    jq
+  ];
+
+  buildInputs = [
+    glib-networking
+    libayatana-appindicator
+    libgit2
+    openssl
+    webkitgtk_4_1
+    zstd
+  ];
+
+  passthru = {
+    inherit (finalAttrs) node_modules;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage=node_modules"
+        "--use-github-releases"
+      ];
+    };
+  };
 
   meta = {
-    description = "Fast and extensible code editor";
+    description = "Lightweight code editor with Git, a terminal and AI agents";
     homepage = "https://github.com/athasdev/athas";
     changelog = "https://github.com/athasdev/athas/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ _0x4bs3nt ];
     mainProgram = "athas";
     platforms = [
