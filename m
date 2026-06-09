From: "mowmdown" <mowmdown@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pkg-name: add gpu-screen-recorder-notification
Date: Tue, 09 Jun 2026 17:30:05 +0000
Message-ID: <530018.patch.06268d81ca7c@nixpkgs.nixlore.dev>
In-Reply-To: <530018@nixpkgs.nixlore.dev>
References: <530018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530018/commits/06268d81ca7cd3bf96030ba634c739c6949e9a0b
X-GitHub-Login: MowMdown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 73 +++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
new file mode 100644
index 000000000000..a807953300c2
--- /dev/null
+++ b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
@@ -0,0 +1,73 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+  pkg-config,
+  meson,
+  ninja,
+  wayland-scanner,
+  libglvnd,
+  libx11,
+  libxkbcommon,
+  libxrandr,
+  libxrender,
+  libxext,
+  wayland,
+  pango,
+  freetype,
+  gitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpu-screen-recorder-notification";
+  version = "1.3.3";
+  strictDeps = true;
+  __structuredAttrs = true;
+  src = fetchgit {
+    url = "https://repo.dec05eba.com/gpu-screen-recorder-notification";
+    tag = finalAttrs.version;
+    hash = "sha256-ejAdrqmZYncTxACJNrP3vSx83KygaV3HdR4kAM5wfN0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libglvnd
+    libx11
+    libxkbcommon
+    libxrandr
+    libxrender
+    libxext
+    wayland
+    pango
+    freetype
+  ];
+
+  postPatch = ''
+      find . -name "meson.build" | xargs grep -l "wayland-scanner" | while read f; do
+        substituteInPlace "$f" \
+          --replace-fail \
+            "wayland_scanner = dependency('wayland-scanner', native: true)
+    wayland_scanner_path = wayland_scanner.get_variable(pkgconfig: 'wayland_scanner')
+    wayland_scanner_prog = find_program(wayland_scanner_path, native: true)" \
+            "wayland_scanner_prog = find_program('wayland-scanner', native: true)"
+      done
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Notification in the style of ShadowPlay for GPU Screen Recorder";
+    homepage = "https://git.dec05eba.com/gpu-screen-recorder-notification/about/";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "gpu-screen-recorder-notification";
+    maintainers = with lib.maintainers; [
+      mowmdown
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
