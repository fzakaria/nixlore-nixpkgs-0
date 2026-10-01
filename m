From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buzz-desktop: init at 0.5.26-unstable-2026-10-03
Date: Thu, 01 Oct 2026 20:31:38 +0000
Message-ID: <569165.patch.07922ce3d7d9@nixpkgs.nixlore.dev>
In-Reply-To: <569165@nixpkgs.nixlore.dev>
References: <569165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569165/commits/07922ce3d7d94abd60b3276b74fd08365b21c1e9
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kleinbem <martin.kleinberger@gmail.com>
---
 pkgs/by-name/bu/buzz-desktop/frontend.nix    |  60 +++++++
 pkgs/by-name/bu/buzz-desktop/package.nix     | 179 +++++++++++++++++++
 pkgs/by-name/bu/buzz-desktop/sherpa-onnx.nix |  39 ++++
 pkgs/by-name/bu/buzz-desktop/sidecars.nix    |  47 +++++
 4 files changed, 325 insertions(+)
 create mode 100644 pkgs/by-name/bu/buzz-desktop/frontend.nix
 create mode 100644 pkgs/by-name/bu/buzz-desktop/package.nix
 create mode 100644 pkgs/by-name/bu/buzz-desktop/sherpa-onnx.nix
 create mode 100644 pkgs/by-name/bu/buzz-desktop/sidecars.nix

diff --git a/pkgs/by-name/bu/buzz-desktop/frontend.nix b/pkgs/by-name/bu/buzz-desktop/frontend.nix
new file mode 100644
index 000000000000..87f5c781be15
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-desktop/frontend.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchPnpmDeps,
+  pnpm_11,
+  pnpmConfigHook,
+  nodejs_24,
+  src,
+  version,
+}:
+
+let
+  pnpm = pnpm_11.override {
+    nodejs-slim = nodejs_24;
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    pname = "buzz-desktop-frontend";
+    inherit version src pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-qxtgbCeivfpAQg2+JOUGCQo7agf0GAARvLle89jFzu4=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "buzz-desktop-frontend";
+  inherit version src pnpmDeps;
+  strictDeps = true;
+
+  pnpmWorkspaces = [ "buzz" ];
+
+  nativeBuildInputs = [
+    nodejs_24
+    pnpm
+    pnpmConfigHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm --filter buzz build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    cp -R desktop/dist/. "$out/"
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    test -f "$out/index.html"
+  '';
+
+  meta = {
+    description = "Web frontend for Buzz Desktop";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/by-name/bu/buzz-desktop/package.nix b/pkgs/by-name/bu/buzz-desktop/package.nix
new file mode 100644
index 000000000000..e2720733acf1
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-desktop/package.nix
@@ -0,0 +1,179 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  callPackage,
+  cargo-tauri,
+  cmake,
+  perl,
+  pkg-config,
+  makeWrapper,
+  wrapGAppsHook3,
+  alsa-lib,
+  gtk3,
+  libopus,
+  libsoup_3,
+  webkitgtk_4_1,
+  glib-networking,
+  gst_all_1,
+  bash,
+  git,
+  ffmpeg-headless,
+  cacert,
+  coreutils,
+}:
+
+let
+  version = "0.5.26-unstable-2026-10-03";
+
+  src = fetchFromGitHub {
+    owner = "block";
+    repo = "buzz";
+    rev = "e982f70fba29cdaa9a8378f118a0e498537bd8db";
+    hash = "sha256-P64V50KiTBwDmsEZDpF+MDWztpqog+SI6s5wL+b6YtI=";
+  };
+
+  workspaceCargoHash = "sha256-9EwiWYHgvjt2l8q/QhgTU9LzNVevS1jwoQA4pZG+GAA=";
+
+  frontend = callPackage ./frontend.nix {
+    inherit src;
+    version = "0.1.0-unstable-2026-10-03";
+  };
+  sidecars = callPackage ./sidecars.nix {
+    inherit src;
+    version = "0.1.0-unstable-2026-10-03";
+    cargoHash = workspaceCargoHash;
+  };
+  sherpaOnnxArchives = callPackage ./sherpa-onnx.nix { };
+
+  rustTarget = stdenv.hostPlatform.rust.rustcTarget;
+
+  gstreamerPlugins = with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-libav
+  ];
+  gstreamerPluginPath = lib.makeSearchPath "lib/gstreamer-1.0" gstreamerPlugins;
+
+  runtimePrograms = [
+    bash
+    git
+    ffmpeg-headless
+  ];
+  runtimePath = lib.makeBinPath runtimePrograms;
+  caBundle = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  registrySetup = ''
+    if [[ -z "''${GST_REGISTRY_1_0:-}" ]]; then
+      cacheHome="''${XDG_CACHE_HOME:-''${HOME:?HOME must be set}/.cache}"
+      export GST_REGISTRY_1_0="$cacheHome/buzz/gstreamer-1.0/registry-${rustTarget}.bin"
+      ${coreutils}/bin/mkdir -p "$cacheHome/buzz/gstreamer-1.0"
+    fi
+  '';
+in
+rustPlatform.buildRustPackage {
+  pname = "buzz-desktop";
+  inherit version src;
+
+  __structuredAttrs = true;
+
+  cargoRoot = "desktop/src-tauri";
+  buildAndTestSubdir = "desktop/src-tauri";
+  cargoHash = "sha256-GQoRKRv0eM94ckLPBsMWHwA3tPqpThm8ZDv0DL4RUZQ=";
+  strictDeps = true;
+
+  postPatch = ''
+    rm -rf desktop/dist
+    cp -R ${frontend} desktop/dist
+    chmod -R u+w desktop/dist
+
+    mkdir -p desktop/src-tauri/binaries
+    for executable in \
+      buzz \
+      buzz-acp \
+      buzz-agent \
+      buzz-backend-kubernetes \
+      buzz-dev-mcp \
+      git-credential-nostr
+    do
+      install -Dm755 \
+        "${sidecars}/bin/$executable" \
+        "desktop/src-tauri/binaries/$executable-${rustTarget}"
+    done
+
+    substituteInPlace desktop/src-tauri/tauri.conf.json \
+      --replace-fail '"beforeBuildCommand": "pnpm build"' '"beforeBuildCommand": null'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    perl
+    pkg-config
+    cargo-tauri.hook
+    makeWrapper
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    gtk3
+    libopus
+    libsoup_3
+    webkitgtk_4_1
+    glib-networking
+  ]
+  ++ gstreamerPlugins;
+
+  env = {
+    AWS_LC_SYS_CMAKE_BUILDER = 1;
+    SHERPA_ONNX_ARCHIVE_DIR = sherpaOnnxArchives;
+  };
+
+  cargoBuildFlags = [
+    "--package"
+    "buzz-desktop"
+  ];
+
+  doNotPostBuildInstallCargoBinaries = true;
+  tauriBuildFlags = [ "--no-sign" ];
+
+  doCheck = false;
+
+  postInstall = ''
+    substituteInPlace $out/share/applications/Buzz.desktop \
+      --replace-fail 'Categories=' 'Categories=Network;Chat;InstantMessaging;'
+    ln -s Buzz.desktop $out/share/applications/buzz-desktop.desktop
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${runtimePath}"
+      --set-default SSL_CERT_FILE "${caBundle}"
+      --set-default BUZZ_SHELL "${lib.getExe bash}"
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${gstreamerPluginPath}"
+    )
+  '';
+
+  postFixup = ''
+    wrapProgramShell "$out/bin/buzz-desktop" \
+      --run ${lib.escapeShellArg registrySetup}
+  '';
+
+  meta = {
+    description = "Desktop client for Buzz, a Nostr-based workspace";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    mainProgram = "buzz-desktop";
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/bu/buzz-desktop/sherpa-onnx.nix b/pkgs/by-name/bu/buzz-desktop/sherpa-onnx.nix
new file mode 100644
index 000000000000..10eb9a1c2e1a
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-desktop/sherpa-onnx.nix
@@ -0,0 +1,39 @@
+{
+  fetchurl,
+  linkFarm,
+  stdenv,
+}:
+
+let
+  version = "1.13.4";
+  archives = {
+    x86_64-linux = {
+      file = "sherpa-onnx-v${version}-linux-x64-static-lib.tar.bz2";
+      hash = "sha256-mLDjGZZCb254JE284ZVVSPLGTo8BxL51uFr3zaoujVw=";
+    };
+    aarch64-linux = {
+      file = "sherpa-onnx-v${version}-linux-aarch64-static-lib.tar.bz2";
+      hash = "sha256-I7M2Fnh8yUnVsUOOl5RVD4BeIIoBTFwiRUgyB8WLvA8=";
+    };
+    aarch64-darwin = {
+      file = "sherpa-onnx-v${version}-osx-arm64-static-lib.tar.bz2";
+      hash = "sha256-V4Adsru3hqXTQ/UVo4/yELQBhCM4vcgE+gdTEtHNJAQ=";
+    };
+  };
+
+  system = stdenv.hostPlatform.system;
+  archive =
+    archives.${system} or (throw "sherpa-onnx ${version} has no prebuilt archive for ${system}");
+
+  archiveFile = fetchurl {
+    name = archive.file;
+    url = "https://github.com/k2-fsa/sherpa-onnx/releases/download/v${version}/${archive.file}";
+    inherit (archive) hash;
+  };
+in
+linkFarm "sherpa-onnx-${version}-archives-${system}" [
+  {
+    name = archive.file;
+    path = archiveFile;
+  }
+]
diff --git a/pkgs/by-name/bu/buzz-desktop/sidecars.nix b/pkgs/by-name/bu/buzz-desktop/sidecars.nix
new file mode 100644
index 000000000000..0b5dbcc198ed
--- /dev/null
+++ b/pkgs/by-name/bu/buzz-desktop/sidecars.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  cmake,
+  perl,
+  pkg-config,
+  openssl,
+  src,
+  version,
+  cargoHash,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "buzz-desktop-sidecars";
+  inherit version src cargoHash;
+
+  nativeBuildInputs = [
+    cmake
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [ openssl ];
+
+  dontUseCmakeConfigure = true;
+
+  cargoBuildFlags = [
+    "--bin=buzz"
+    "--bin=buzz-acp"
+    "--bin=buzz-agent"
+    "--bin=buzz-backend-kubernetes"
+    "--bin=buzz-dev-mcp"
+    "--bin=git-credential-nostr"
+  ];
+
+  doCheck = false;
+
+  preBuild = ''
+    export RUSTFLAGS="--remap-path-prefix=$NIX_BUILD_TOP=/build ''${RUSTFLAGS:-}"
+  '';
+
+  meta = {
+    description = "Bundled sidecar binaries for Buzz Desktop";
+    homepage = "https://github.com/block/buzz";
+    license = lib.licenses.asl20;
+  };
+}
