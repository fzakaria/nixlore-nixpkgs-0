From: "tuhana" <tuhana.cat+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] impactor: init at 2.5.0
Date: Tue, 09 Jun 2026 19:38:40 +0000
Message-ID: <530056.patch.c7431c14ae15@nixpkgs.nixlore.dev>
In-Reply-To: <530056@nixpkgs.nixlore.dev>
References: <530056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530056/commits/c7431c14ae15d1aef9e1c337bdb8dce2fada1107
X-GitHub-Login: catuhana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/im/impactor/package.nix | 88 ++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/im/impactor/package.nix

diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
new file mode 100644
index 000000000000..d1e1763a3300
--- /dev/null
+++ b/pkgs/by-name/im/impactor/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  copyDesktopItems,
+  gtk3,
+  libayatana-appindicator,
+  libxkbcommon,
+  vulkan-loader,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "impactor";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "claration";
+    repo = "Impactor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yFdLgUyh5qEEV+m0sNTgmevVMzaNbgYU/v5YdXZePk4=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-cLq1W8yqwKvyUksOlI8Gkt36zu1i7MYJzLcxXvyAjsU=";
+  cargoBuildFlags = [
+    "--package=plumeimpactor"
+    "--package=plumesign"
+  ];
+
+  # The only tests in the workspace live in the vendored forks under
+  # `3rdparty/` and require network access.
+  doCheck = false;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    gtk3
+
+    libx11
+    libxcursor
+    libxi
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
+
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+    "${finalAttrs.src}/package/linux/dev.khcrysalis.PlumeImpactor.desktop"
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    mkdir -p $out/share
+    cp -r package/linux/icons $out/share/
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf $out/bin/plumeimpactor \
+      --add-rpath ${
+        lib.makeLibraryPath [
+          vulkan-loader
+          wayland
+          libxkbcommon
+          libayatana-appindicator
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Feature-rich iOS/tvOS sideloading application";
+    homepage = "https://impactor.claration.dev";
+    changelog = "https://github.com/claration/Impactor/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [ tuhana ];
+    mainProgram = "plumeimpactor";
+  };
+})
