From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitcomet: init at 0.2.1
Date: Thu, 20 Aug 2026 13:18:36 +0000
Message-ID: <554700.patch.8e43ae07b877@nixpkgs.nixlore.dev>
In-Reply-To: <554700@nixpkgs.nixlore.dev>
References: <554700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554700/commits/8e43ae07b877e7c0041853c0bf651ca9aebc5e61
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitcomet/package.nix | 138 +++++++++++++++++++++++++++
 1 file changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitcomet/package.nix

diff --git a/pkgs/by-name/gi/gitcomet/package.nix b/pkgs/by-name/gi/gitcomet/package.nix
new file mode 100644
index 000000000000..484e0efc656b
--- /dev/null
+++ b/pkgs/by-name/gi/gitcomet/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  desktop-file-utils,
+  fontconfig,
+  freetype,
+  zlib,
+  libxcb,
+  libxkbcommon,
+  libGL,
+  vulkan-loader,
+  wayland,
+  git,
+  xdg-utils,
+  makeWrapper,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gitcomet";
+  version = "0.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Auto-Explore";
+    repo = "GitComet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VRd3HHYuHfOebAT3yC5Tv4CJdFUJkZJHQ8vTzY78OQ0=";
+  };
+
+  cargoHash = "sha256-L/UXaXC1zymbNfv7SGmOYSvUy/767mAWqL+3jwJwWcE=";
+
+  cargoDepsName = finalAttrs.pname;
+
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    desktop-file-utils
+    makeWrapper
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    zlib
+    libxcb
+    libxkbcommon
+  ];
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "ui-gpui"
+    "gix"
+  ];
+
+  cargoBuildFlags = [
+    "--package=gitcomet"
+    "--bin=gitcomet"
+  ];
+
+  checkNoDefaultFeatures = true;
+  checkFeatures = [ "gix" ];
+  cargoTestFlags = [
+    "--workspace"
+    "--exclude=gitcomet-ui-gpui"
+  ];
+
+  nativeCheckInputs = [
+    git
+    writableTmpDirAsHomeHook
+  ];
+
+  GIT_PAGER = "cat";
+  dontUseCargoParallelTests = true;
+
+  postInstall = ''
+    install -Dm644 assets/linux/gitcomet.desktop \
+      $out/share/applications/gitcomet.desktop
+    desktop-file-validate $out/share/applications/gitcomet.desktop
+
+    for size in 32 48 128 256 512; do
+      install -Dm644 "assets/linux/hicolor/''${size}x''${size}/apps/gitcomet.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/gitcomet.png"
+    done
+  '';
+
+  postFixup = ''
+    patchelf $out/bin/gitcomet --add-rpath ${
+      lib.makeLibraryPath [
+        libGL
+        vulkan-loader
+        wayland
+      ]
+    }
+
+    wrapProgram $out/bin/gitcomet \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          git
+          xdg-utils
+        ]
+      }" \
+      --set-default GITCOMET_NO_UPDATE_CHECK 1
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=^v([0-9]+[.][0-9]+[.][0-9]+)$"
+    ];
+  };
+
+  meta = {
+    description = "Fast, resource-efficient Git GUI written in Rust";
+    homepage = "https://gitcomet.dev";
+    changelog = "https://github.com/Auto-Explore/GitComet/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      agpl3Only
+      ofl
+    ];
+    maintainers = with lib.maintainers; [
+      rachalaraj
+      havunen
+    ];
+    mainProgram = "gitcomet";
+    platforms = lib.platforms.linux;
+  };
+})
