From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nebula-de-esser: init at 3.2.0
Date: Wed, 03 Jun 2026 14:07:35 +0000
Message-ID: <527579.patch.89797b325ab4@nixpkgs.nixlore.dev>
In-Reply-To: <527579@nixpkgs.nixlore.dev>
References: <527579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527579/commits/89797b325ab4b63fe8e6795e3627407d88145fde
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: gemini cli
---
 pkgs/by-name/ne/nebula-de-esser/package.nix | 90 +++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/ne/nebula-de-esser/package.nix

diff --git a/pkgs/by-name/ne/nebula-de-esser/package.nix b/pkgs/by-name/ne/nebula-de-esser/package.nix
new file mode 100644
index 000000000000..80db86f1e337
--- /dev/null
+++ b/pkgs/by-name/ne/nebula-de-esser/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libGL,
+  libx11,
+  libxcursor,
+  libxrandr,
+  libxinerama,
+  libxi,
+  libxcb,
+  libxkbcommon,
+  fontconfig,
+  freetype,
+  autoPatchelfHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nebula-de-esser";
+  version = "3.2.0";
+
+  src = fetchFromGitHub {
+    owner = "subhankardas15071992-cloud";
+    repo = "Nebula-De-Esser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N+tVlhGTBRXZDKGRYo2WUamiekTe1FXvpqm34lwu2Z8=";
+  };
+
+  cargoHash = "sha256-+z6oFjmPr2bLf81F4Q3dJC+x+RWeZnnnMHrWLphTsq0=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libx11
+    libxcursor
+    libxrandr
+    libxinerama
+    libxi
+    libxcb
+    libxkbcommon
+    fontconfig
+    freetype
+  ];
+
+  cargoBuildFlags = [
+    "--package"
+    "xtask"
+  ];
+
+  postBuild = ''
+    cargo run --release --package xtask -- bundle nebula_desser --release
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    clapDir="${
+      if stdenv.hostPlatform.isDarwin then "$out/Library/Audio/Plug-Ins/CLAP" else "$out/lib/clap"
+    }"
+    vst3Dir="${
+      if stdenv.hostPlatform.isDarwin then "$out/Library/Audio/Plug-Ins/VST3" else "$out/lib/vst3"
+    }"
+
+    mkdir -p "$clapDir" "$vst3Dir"
+
+    cp -r "target/bundled/Nebula De-Esser.clap" "$clapDir/"
+    cp -r "target/bundled/Nebula De-Esser.vst3" "$vst3Dir/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Nebula De-Esser - Rust de-esser plugin for CLAP and VST3";
+    homepage = "https://github.com/subhankardas15071992-cloud/Nebula-De-Esser";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ eymeric ];
+    platforms = lib.platforms.unix;
+  };
+})
