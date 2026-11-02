From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dragon-media-backend: init at 0.90.1
Date: Mon, 02 Nov 2026 04:18:19 +0000
Message-ID: <582084.patch.d75d531a18fe@nixpkgs.nixlore.dev>
In-Reply-To: <582084@nixpkgs.nixlore.dev>
References: <582084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582084/commits/d75d531a18fe7a5d65d40b25c62b5924583b9da9
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dr/dragon-media-backend/package.nix       | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/dr/dragon-media-backend/package.nix

diff --git a/pkgs/by-name/dr/dragon-media-backend/package.nix b/pkgs/by-name/dr/dragon-media-backend/package.nix
new file mode 100644
index 000000000000..9bba7b55c574
--- /dev/null
+++ b/pkgs/by-name/dr/dragon-media-backend/package.nix
@@ -0,0 +1,80 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  cmake,
+  pkg-config,
+  kdePackages,
+  ffmpeg,
+  sdl3,
+  kissfft,
+  kissfftFloat,
+  libcdio,
+  pipewire,
+  libpulseaudio,
+  gitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dragon-media-backend";
+  version = "0.90.1";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "libraries";
+    repo = "dragon-media-backend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V//h2YnTZSzNtgTyJu2+IWlvB30dPA0Ar3A5jBcNDIY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    pkg-config
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtdeclarative
+    kdePackages.kio
+    ffmpeg
+    kdePackages.qcoro
+    sdl3
+    kissfft
+    kissfftFloat
+    kdePackages.libkcddb
+    libcdio
+    pipewire
+    libpulseaudio
+  ];
+
+  dontWrapQtApps = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Qt C++ library intended for desktop music players";
+    homepage = "https://invent.kde.org/libraries/dragon-media-backend";
+    donationPage = "https://kde.org/donate/";
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.coca ];
+    # Licenses referenced from `reuse lint`
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          lgpl21Only
+          lgpl3Only
+          # pkgs/kde/lib/mk-kde-derivation.nix uses this for LicenseRef-KDE-Accepted-LGPL
+          lgpl3Plus
+        ])
+        bsd3
+        cc-by-40
+        cc-by-sa-40
+        cc0
+        mit
+        zlib
+      ];
+  };
+})
