From: "YongDo-Hyun" <froster12@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] projtlauncher-unwrapped: init at 0.0.3-4
Date: Sat, 20 Dec 2025 13:47:51 +0000
Message-ID: <472712.patch.ec7cf0c58261@nixpkgs.nixlore.dev>
In-Reply-To: <472712@nixpkgs.nixlore.dev>
References: <472712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472712/commits/ec7cf0c5826125ae26e8634db8546dfc23219081
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/projtlauncher-unwrapped/package.nix    | 101 ++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/pr/projtlauncher-unwrapped/package.nix

diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
new file mode 100644
index 000000000000..97a7ba51f29f
--- /dev/null
+++ b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
@@ -0,0 +1,101 @@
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
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "Project-Tick";
+    repo = "ProjT-Launcher";
+    tag = finalAttrs.version;
+    hash = "sha256-+josMV3s6g63tLqGNbrBrbrl6Y36+uRmpiVMtbi57Ug=";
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
+  meta = {
+    description = "ProjT Launcher an free, open-source Minecraft launcher.";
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
