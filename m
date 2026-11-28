From: "Shen Junru" <frederickshen@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sjmcl: init at 1.4.1
Date: Sat, 28 Nov 2026 14:53:55 +0000
Message-ID: <594593.patch.adfc8ababacf@nixpkgs.nixlore.dev>
In-Reply-To: <594593@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593/commits/adfc8ababacfa2aa1776621340be57f8a3876c51
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sj/sjmcl-unwrapped/package.nix |  79 ++++++++++++
 pkgs/by-name/sj/sjmcl/package.nix           | 128 ++++++++++++++++++++
 2 files changed, 207 insertions(+)
 create mode 100644 pkgs/by-name/sj/sjmcl-unwrapped/package.nix
 create mode 100644 pkgs/by-name/sj/sjmcl/package.nix

diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
new file mode 100644
index 000000000000..a72b73e5770d
--- /dev/null
+++ b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  cargo-tauri,
+  fetchFromGitHub,
+  nodejs,
+  pnpm,
+  pnpmConfigHook,
+  fetchPnpmDeps,
+  pkg-config,
+  rustPlatform,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+  glib-networking,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sjmcl-unwrapped";
+  version = "1.4.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "UNIkeEN";
+    repo = "SJMCL";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WiIJfsJXvLsFc8bw7bJ4Gm93Bkt/vaveLbD4NKdbkY8=";
+  };
+
+  cargoHash = "sha256-75dJmHXWBW88OHPvc8iSrYiLVyC49ARwzu7APMpxFGk=";
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoTestFlags = [
+    # unit tests only exist in workspace member crates
+    "--workspace"
+    # skip doctests (doc examples are not compilable code)
+    "--lib"
+    "--bins"
+    "--tests"
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-3AeIVZQN3bgnEshF6tnYDXbmLSyXDOwUSN32mEXOi7g=";
+  };
+
+  nativeBuildInputs = [
+    pnpm
+    pnpmConfigHook
+    nodejs
+
+    cargo-tauri.hook
+    wrapGAppsHook4
+
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    webkitgtk_4_1
+  ];
+
+  meta = {
+    description = "Open source Minecraft launcher designed by SJTU Minecraft Club";
+    homepage = "https://mc.sjtu.cn/sjmcl";
+    changelog = "https://github.com/UNIkeEN/SJMCL/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ frdrckii ];
+    mainProgram = "SJMCL";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
new file mode 100644
index 000000000000..6b451eecd4aa
--- /dev/null
+++ b/pkgs/by-name/sj/sjmcl/package.nix
@@ -0,0 +1,128 @@
+{
+  addDriverRunpath,
+  alsa-lib,
+  desktop-file-utils,
+  flite,
+  gamemode,
+  glfw3-minecraft,
+  jdk17,
+  jdk21,
+  jdk25,
+  jdk8,
+  lib,
+  libGL,
+  libjack2,
+  libpulseaudio,
+  libusb1,
+  libx11,
+  libxcursor,
+  libxext,
+  libxrandr,
+  libxxf86vm,
+  makeWrapper,
+  openal,
+  pciutils,
+  pipewire,
+  sjmcl-unwrapped,
+  stdenv,
+  symlinkJoin,
+  udev,
+  vulkan-loader,
+  xrandr,
+
+  additionalLibs ? [ ],
+  additionalPrograms ? [ ],
+  jdks ? [
+    jdk25
+    jdk21
+    jdk17
+    jdk8
+  ],
+
+  curseForgeAPIKey ? null,
+}:
+
+let
+
+  runtimeLibs = [
+    # openal
+    alsa-lib
+    libjack2
+    libpulseaudio
+    openal
+    pipewire
+
+    # glfw
+    glfw3-minecraft
+    libGL
+    libx11
+    libxcursor
+    libxext
+    libxrandr
+    libxxf86vm
+
+    addDriverRunpath.driverLink
+    flite # narrator support
+    gamemode.lib # gamemode support
+    (lib.getLib stdenv.cc.cc) # lwjgl
+    libusb1 # controller support
+    udev # oshi
+    vulkan-loader # VulkanMod's lwjgl
+  ]
+  ++ additionalLibs;
+
+  runtimePrograms = [
+    desktop-file-utils # Tauri
+    pciutils # need lspci
+    xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
+  ]
+  ++ additionalPrograms;
+
+in
+
+symlinkJoin {
+  pname = "sjmcl";
+  inherit (sjmcl-unwrapped) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  paths = [ sjmcl-unwrapped ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    makeWrapperArgs+=(
+      --prefix PATH : ${lib.makeBinPath jdks}
+      ${lib.optionalString (lib.isString curseForgeAPIKey) ''
+        --set-default SJMCL_CURSEFORGE_API_KEY ${lib.escapeShellArg curseForgeAPIKey}
+      ''}
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
+        --prefix PATH : "${lib.makeBinPath runtimePrograms}"
+      ''}
+    )
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/bin
+
+    makeWrapper $out/Applications/SJMCL.app/Contents/MacOS/SJMCL \
+        $out/bin/SJMCL \
+        "''${makeWrapperArgs[@]}"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/SJMCL "''${makeWrapperArgs[@]}"
+  '';
+
+  meta = {
+    inherit (sjmcl-unwrapped.meta)
+      description
+      homepage
+      changelog
+      license
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
+}
