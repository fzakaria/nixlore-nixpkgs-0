From: "vMohammad24" <git@vmohammad.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] framr: init at 0.17.0
Date: Thu, 20 Aug 2026 18:53:21 +0000
Message-ID: <554784.patch.e9a19299d15e@nixpkgs.nixlore.dev>
In-Reply-To: <554784@nixpkgs.nixlore.dev>
References: <554784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554784/commits/e9a19299d15e774c7db87389562e79649d533d0c
X-GitHub-Login: vMohammad24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framr/package.nix | 80 +++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/fr/framr/package.nix

diff --git a/pkgs/by-name/fr/framr/package.nix b/pkgs/by-name/fr/framr/package.nix
new file mode 100644
index 000000000000..fb39a8592ee1
--- /dev/null
+++ b/pkgs/by-name/fr/framr/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installShellFiles,
+  dbus,
+  wayland,
+  libxkbcommon,
+  cairo,
+  pango,
+  libxcursor,
+  mesa,
+  libgbm,
+  libdrm,
+  ffmpeg,
+  alsa-lib,
+  pipewire,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "framr";
+  version = "0.17.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vMohammad24";
+    repo = "framr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w3IUyWANnn8VTXFPyoyHiQRsozx6ML0kHlEyP3+QT18=";
+  };
+
+  cargoHash = "sha256-rUhATkJ0R066ljC0ybGG43xNKc+YRaav+n8YZDEhSXM=";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    installShellFiles
+  ];
+
+  buildInputs = [
+    alsa-lib
+    cairo
+    dbus
+    ffmpeg
+    libdrm
+    libgbm
+    libxcursor
+    libxkbcommon
+    mesa
+    pango
+    pipewire
+    wayland
+  ];
+
+  postInstall = ''
+    install -Dm644 assets/framr-handler.desktop \
+      $out/share/applications/framr-handler.desktop
+
+    installShellCompletion --cmd framr \
+      --bash <($out/bin/framr completions bash) \
+      --zsh <($out/bin/framr completions zsh) \
+      --fish <($out/bin/framr completions fish)
+
+    $out/bin/framr man man-pages
+    installManPage man-pages/*.1
+  '';
+
+  meta = {
+    description = "Wayland screenshot, annotation and screen recording tool with ShareX-compatible uploads";
+    homepage = "https://github.com/vMohammad24/framr";
+    changelog = "https://github.com/vMohammad24/framr/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ vmohammad ];
+    mainProgram = "framr";
+    platforms = lib.platforms.linux;
+  };
+})
