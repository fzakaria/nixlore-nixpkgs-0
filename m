From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infinidream: init at 0.16.1
Date: Thu, 17 Sep 2026 17:36:10 +0000
Message-ID: <564296.patch.df1f2d823206@nixpkgs.nixlore.dev>
In-Reply-To: <564296@nixpkgs.nixlore.dev>
References: <564296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564296/commits/df1f2d8232065590f30ec033d525ed7cbdc6bd2c
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/infinidream/package.nix | 103 ++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/in/infinidream/package.nix

diff --git a/pkgs/by-name/in/infinidream/package.nix b/pkgs/by-name/in/infinidream/package.nix
new file mode 100644
index 000000000000..3865ca0035e7
--- /dev/null
+++ b/pkgs/by-name/in/infinidream/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gitMinimal,
+  shaderc,
+  wayland-scanner,
+  boost,
+  curl,
+  ffmpeg-headless,
+  libpng,
+  openssl,
+  libx11,
+  libxrender,
+  libdecor,
+  libxkbcommon,
+  wayland,
+  wayland-protocols,
+  vulkan-headers,
+  vulkan-loader,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "infinidream";
+  version = "0.16.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "e-dream-ai";
+    repo = "client";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-HfztvWByKt4L1m2pZWSRz7Md+nvQR6P/YmvfdM+MqIU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/client_generic/LinuxBuild";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gitMinimal
+    shaderc
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    boost
+    curl
+    ffmpeg-headless
+    libpng
+    openssl
+
+    libx11
+    libxrender
+
+    libdecor
+    libxkbcommon
+    wayland
+    wayland-protocols
+    vulkan-headers
+    vulkan-loader
+  ];
+
+  cmakeFlags = [
+    "-DAPP_VERSION=${finalAttrs.version}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 infinidream "$out/bin/infinidream"
+
+    if [ -d shaders ]; then
+      cp -r shaders "$out/bin/shaders"
+    fi
+
+    if [ -f BuildData.json ]; then
+      install -Dm644 BuildData.json "$out/bin/BuildData.json"
+    fi
+
+    install -Dm644 \
+      ../infinidream.desktop \
+      "$out/share/applications/infinidream.desktop"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Generative visual screensaver, originally Electric Sheep";
+    homepage = "https://infinidream.ai/";
+    changelog = "https://github.com/e-dream-ai/client/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "infinidream";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      mikecm
+    ];
+  };
+})
