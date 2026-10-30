From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: herdr-desktop at 0.1.9
Date: Fri, 30 Oct 2026 11:10:10 +0000
Message-ID: <580925.patch.97bc730ccfae@nixpkgs.nixlore.dev>
In-Reply-To: <580925@nixpkgs.nixlore.dev>
References: <580925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580925/commits/97bc730ccfaeac780c089bf22db5ca2fa2b61eab
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/herdr-core/package.nix    |  77 ++++++++++++
 pkgs/by-name/he/herdr-desktop/package.nix | 143 ++++++++++++++++++++++
 2 files changed, 220 insertions(+)
 create mode 100644 pkgs/by-name/he/herdr-core/package.nix
 create mode 100644 pkgs/by-name/he/herdr-desktop/package.nix

diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
new file mode 100644
index 000000000000..4d2615d2108e
--- /dev/null
+++ b/pkgs/by-name/he/herdr-core/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  zig_0_16,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "herdr-core";
+  version = "0.1.11";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "herdrdev";
+    repo = "herdr-core";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-TyGs2nayqd41hbWt42VV5dp29pUNPs+xdBE/h9xkLXc=";
+  };
+
+  cargoHash = "sha256-5sRwPq8HqFtqfhJNhSoNbvb1onjLkhMMwjMHyaboYwI=";
+
+  zigDeps = zig_0_16.fetchDeps {
+    inherit (finalAttrs) pname version;
+    src = "${finalAttrs.src}/vendor/ghostty";
+    fetchAll = true;
+    hash = "sha256-G9xbZ/pyQTDIfzG0h++i70a45zpwyYpZMBZfAnoOQw0=";
+  };
+
+  # Bundled Zig runtimes cause overlapping unwind frames when linked with Rust.
+  postPatch = ''
+    substituteInPlace vendor/ghostty/src/build/GhosttyLibVt.zig \
+      --replace-fail 'lib.bundle_compiler_rt = true;' 'lib.bundle_compiler_rt = false;' \
+      --replace-fail 'lib.bundle_ubsan_rt = true;' 'lib.bundle_ubsan_rt = false;'
+  '';
+
+  env.ZIG = lib.getExe zig_0_16;
+
+  preBuild = ''
+    export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
+    cp -rL ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+    chmod -R u+w "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  # Tests depend on host process state and paths outside the build sandbox.
+  doCheck = false;
+
+  postInstall = ''
+    ln -s herdr-core $out/bin/hc
+    install -Dm644 LICENSE -t $out/share/licenses/herdr-core
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--custom-dep"
+      "zigDeps"
+    ];
+  };
+
+  meta = {
+    description = "Persistent terminal and coding agent backend for Herdr";
+    homepage = "https://github.com/herdrdev/herdr-core";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ munksgaard ];
+    mainProgram = "hc";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/he/herdr-desktop/package.nix b/pkgs/by-name/he/herdr-desktop/package.nix
new file mode 100644
index 000000000000..b8053aac3d4d
--- /dev/null
+++ b/pkgs/by-name/he/herdr-desktop/package.nix
@@ -0,0 +1,143 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  zig_0_16,
+  clang,
+  pkg-config,
+  fontconfig,
+  freetype,
+  libxcb,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  herdr-core,
+  xdg-utils,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "herdr-desktop";
+  version = "0.1.9";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "herdrdev";
+    repo = "herdr-app";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-XXAcJWwaaec/E941NkGAiCWgeHyT5jpYKcfz+8mbkvI=";
+  };
+
+  cargoHash = "sha256-NOLcdtc9zLojjkEwGbjiTGTxDhX9w42hWtNrrE3kID4=";
+
+  zigDeps = zig_0_16.fetchDeps {
+    inherit (finalAttrs) pname version;
+    src = "${finalAttrs.src}/vendor/ghostty";
+    fetchAll = true;
+    hash = "sha256-G9xbZ/pyQTDIfzG0h++i70a45zpwyYpZMBZfAnoOQw0=";
+  };
+
+  nativeBuildInputs = [
+    clang
+    rustPlatform.bindgenHook
+    pkg-config
+    makeBinaryWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libxcb
+    libxkbcommon
+    wayland
+  ];
+
+  # Bundled Zig runtimes cause overlapping unwind frames when linked with Rust.
+  postPatch = ''
+    substituteInPlace vendor/ghostty/src/build/GhosttyLibVt.zig \
+      --replace-fail 'lib.bundle_compiler_rt = true;' 'lib.bundle_compiler_rt = false;' \
+      --replace-fail 'lib.bundle_ubsan_rt = true;' 'lib.bundle_ubsan_rt = false;'
+  '';
+
+  env.ZIG = lib.getExe zig_0_16;
+
+  preBuild = ''
+    export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
+    cp -rL ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+    chmod -R u+w "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  # The graphical tests require a display and a Vulkan device.
+  doCheck = false;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "herdr-app";
+      desktopName = "Herdr";
+      comment = "Terminals and coding agents that keep running";
+      exec = "herdr-app";
+      icon = "herdr-app";
+      terminal = false;
+      categories = [ "Development" ];
+      startupWMClass = "herdr-app";
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 assets/icons/herdr-ui-icon-clean.svg \
+      $out/share/icons/hicolor/scalable/apps/herdr-app.svg
+    install -Dm644 LICENSE THIRD-PARTY-NOTICES -t $out/share/licenses/herdr-desktop
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/herdr-app \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          herdr-core
+          xdg-utils
+        ]
+      } \
+      --suffix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libxcb
+          libxkbcommon
+          vulkan-loader
+          wayland
+        ]
+      }
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--custom-dep"
+      "zigDeps"
+    ];
+  };
+
+  meta = {
+    description = "Desktop app for persistent terminals and coding agents";
+    homepage = "https://github.com/herdrdev/herdr-app";
+    changelog = "https://github.com/herdrdev/herdr-app/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      ofl
+      mit # Symbols Nerd Font
+    ];
+    maintainers = with lib.maintainers; [ munksgaard ];
+    mainProgram = "herdr-app";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
