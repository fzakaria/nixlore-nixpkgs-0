From: "YongDo-Hyun" <froster12@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] projtlauncher: add unwrapped package
Date: Mon, 24 Nov 2025 19:53:06 +0000
Message-ID: <464679.patch.0876186008c3@nixpkgs.nixlore.dev>
In-Reply-To: <464679@nixpkgs.nixlore.dev>
References: <464679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464679/commits/0876186008c31edce25e734380fc0fa39d44c824
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/projtlauncher-unwrapped/package.nix    | 119 ++++++++++++++++++
 1 file changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/pr/projtlauncher-unwrapped/package.nix

diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
new file mode 100644
index 000000000000..905d1c46aa4b
--- /dev/null
+++ b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
@@ -0,0 +1,119 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  cmark,
+  extra-cmake-modules,
+  fetchpatch2,
+  gamemode,
+  ghc_filesystem,
+  jdk17,
+  kdePackages,
+  ninja,
+  nix-update-script,
+  stripJavaArchivesHook,
+  tomlplusplus,
+  zlib,
+  msaClientID ? null,
+  gamemodeSupport ? stdenv.hostPlatform.isLinux,
+}:
+
+assert lib.assertMsg (
+  gamemodeSupport -> stdenv.hostPlatform.isLinux
+) "gamemodeSupport is only available on Linux.";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "projtlauncher";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Project-Tick";
+    repo = "ProjT-Launcher";
+    tag = finalAttrs.version;
+    hash = "sha256-26NfnIfjngFb6cZeAq6NeQ7XGafhaJWwR8MOGAO9uiQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    extra-cmake-modules
+    jdk17
+    stripJavaArchivesHook
+  ];
+
+  buildInputs = [
+    cmark
+    kdePackages.qtbase
+    kdePackages.qtnetworkauth
+    kdePackages.quazip
+    tomlplusplus
+    zlib
+  ]
+  ++ lib.optional gamemodeSupport gamemode;
+
+  cmakeFlags = [
+    # downstream branding
+    (lib.cmakeFeature "Launcher_BUILD_PLATFORM" "nixpkgs")
+  ]
+  ++ lib.optionals (msaClientID != null) [
+    (lib.cmakeFeature "Launcher_MSA_CLIENT_ID" (toString msaClientID))
+  ]
+  ++ lib.optionals (lib.versionOlder kdePackages.qtbase.version "6") [
+    (lib.cmakeFeature "Launcher_QT_VERSION_MAJOR" "5")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # we wrap our binary manually
+    (lib.cmakeFeature "INSTALL_BUNDLE" "nodeps")
+    # disable built-in updater
+    (lib.cmakeFeature "MACOSX_SPARKLE_UPDATE_FEED_URL" "''")
+    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/Applications/")
+  ];
+
+  doCheck = true;
+
+  dontWrapQtApps = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = stdenv.mkDerivation {
+      name = "projtlauncher-version-test";
+      nativeBuildInputs = [ finalAttrs.finalPackage ];
+      dontUnpack = true;
+      buildPhase = ''
+        ${finalAttrs.finalPackage}/bin/projtlauncher --version
+      '';
+      installPhase = ''
+        touch $out
+      '';
+    };
+  };
+
+  meta = {
+    description = "ProjT‑Launcher lets you manage Minecraft versions, mods, and worlds, standing out with new and upcoming features.";
+    longDescription = ''
+      This application lets you create and manage multiple
+      independent Minecraft instances, each with its own
+      unique mods, texture packs, worlds, and settings.
+      Easily switch between different setups without conflicts,
+      keep all your saves and customizations organized, and
+      configure options for each instance through a simple and
+      intuitive interface. Perfect for players who want to
+      experiment with different modpacks, resource packs, or
+      gameplay styles while keeping everything neatly separated.
+    '';
+    homepage = "https://projtlauncher.yongdohyun.org.tr/";
+    changelog = "https://github.com/Project-Tick/ProjT-Launcher/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [
+      gpl3Plus
+      gpl3Only
+      asl20
+      cc-by-sa-40
+    ];
+    maintainers = with lib.maintainers; [
+      yongdohyun
+    ];
+    mainProgram = "projtlauncher";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
