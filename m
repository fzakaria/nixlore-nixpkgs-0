From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disktree: init at 0.10.1
Date: Fri, 25 Sep 2026 12:25:56 +0000
Message-ID: <566832.patch.c4878dda49bf@nixpkgs.nixlore.dev>
In-Reply-To: <566832@nixpkgs.nixlore.dev>
References: <566832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566832/commits/c4878dda49bf3b1cfd34d1cbc5faa7adf980281d
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the latest GPUI disk usage treemap release with desktop integration.

Release notes: https://github.com/tobi/disktree/releases/tag/v0.10.1

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/di/disktree/package.nix | 85 ++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/di/disktree/package.nix

diff --git a/pkgs/by-name/di/disktree/package.nix b/pkgs/by-name/di/disktree/package.nix
new file mode 100644
index 000000000000..463cde3d702f
--- /dev/null
+++ b/pkgs/by-name/di/disktree/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  desktop-file-utils,
+  makeBinaryWrapper,
+  fontconfig,
+  freetype,
+  libGL,
+  libxcb,
+  libxkbcommon,
+  openssl,
+  vulkan-loader,
+  wayland,
+  gitMinimal,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "disktree";
+  version = "0.10.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tobi";
+    repo = "disktree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HoJjSLQeLEK20SpEd40DakAwV6WTdtcWM779YCjI3Jk=";
+  };
+
+  cargoHash = "sha256-+IG75eHRo1+4Sg5dq+b77UWYLKQlqPH30WtAnND/Cbk=";
+
+  nativeBuildInputs = [
+    pkg-config
+    desktop-file-utils
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libGL
+    libxcb
+    libxkbcommon
+    openssl
+    vulkan-loader
+    wayland
+  ];
+
+  cargoBuildFlags = [ "--package=disktree-app" ];
+  cargoTestFlags = [ "--package=disktree-core" ];
+
+  postInstall = ''
+    install -Dm644 assets/disktree.svg \
+      "$out/share/icons/hicolor/scalable/apps/disktree.svg"
+    install -d "$out/share/applications"
+    substitute packaging/disktree.desktop.in \
+      "$out/share/applications/disktree.desktop" \
+      --replace-fail '@BINDIR@' "$out/bin" \
+      --replace-fail '@VERSION@' '${finalAttrs.version}'
+    desktop-file-validate "$out/share/applications/disktree.desktop"
+  '';
+
+  postFixup = ''
+    patchelf "$out/bin/disktree" --add-rpath ${
+      lib.makeLibraryPath [
+        libGL
+        vulkan-loader
+        wayland
+      ]
+    }
+    wrapProgram "$out/bin/disktree" \
+      --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
+  meta = {
+    description = "Disk usage treemap for finding and removing files";
+    homepage = "https://github.com/tobi/disktree";
+    changelog = "https://github.com/tobi/disktree/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ domenkozar ];
+    mainProgram = "disktree";
+    platforms = lib.platforms.linux;
+  };
+})
