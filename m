From: "iciclejj" <55782191+iciclejj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scran: init at 0.8.1
Date: Sat, 18 Apr 2026 13:57:07 +0000
Message-ID: <511155.patch.aeaa3bf89b9f@nixpkgs.nixlore.dev>
In-Reply-To: <511155@nixpkgs.nixlore.dev>
References: <511155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511155/commits/aeaa3bf89b9fbbe3cd637dc868f7d647db75f47f
X-GitHub-Login: iciclejj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/sc/scran/package.nix | 82 +++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/sc/scran/package.nix

diff --git a/pkgs/by-name/sc/scran/package.nix b/pkgs/by-name/sc/scran/package.nix
new file mode 100644
index 000000000000..144e8f547048
--- /dev/null
+++ b/pkgs/by-name/sc/scran/package.nix
@@ -0,0 +1,82 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  wayland,
+  wayland-scanner,
+  wayland-protocols,
+  blend2d,
+  libxkbcommon,
+  ffmpeg,
+  pipewire,
+  basu,
+  systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "scran";
+  version = "0.8.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "iciclejj";
+    repo = "scran";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jDCyjP3BdldZXOj7Dz+TCGb4RA0fBjxy2fdEMfBz7H8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    wayland-scanner
+    wayland-protocols
+    wayland
+    blend2d
+    libxkbcommon
+    ffmpeg
+    pipewire
+    (if systemdSupport then systemd else basu)
+  ];
+
+  buildType = "release";
+  buildFlags = [ finalAttrs.buildType ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D build/${finalAttrs.buildType}/scran $out/bin/scran
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "scran";
+      exec = "scran";
+      desktopName = "Scran";
+      genericName = "Screen Capture";
+      categories = [
+        "Utility"
+        "Graphics"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Sway screen capture";
+    mainProgram = "scran";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/iciclejj/scran";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      iciclejj
+    ];
+  };
+})
