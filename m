From: "Kruemmelspalter" <kruemmelspalter@kruemmelspalter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noctalia: init at 5.0.0-unstable-2026-06-11
Date: Thu, 11 Jun 2026 17:55:30 +0000
Message-ID: <530804.patch.16382d1eab98@nixpkgs.nixlore.dev>
In-Reply-To: <530804@nixpkgs.nixlore.dev>
References: <530804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530804/commits/16382d1eab981a4d835f9867a8affd5d8108cbfe
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noctalia/package.nix | 105 +++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/no/noctalia/package.nix

diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
new file mode 100644
index 000000000000..d4eeb983cc4e
--- /dev/null
+++ b/pkgs/by-name/no/noctalia/package.nix
@@ -0,0 +1,105 @@
+### adapted from upstream at <https://github.com/noctalia-dev/noctalia/blob/d967ed5f5484e57866350106be8bfe3b50f90cfd/nix/package.nix> (licensed MIT)
+{
+  lib,
+  config,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  wayland,
+  wayland-protocols,
+  libGL,
+  libglvnd,
+  freetype,
+  fontconfig,
+  cairo,
+  pango,
+  harfbuzz,
+  libxkbcommon,
+  sdbus-cpp_2,
+  systemdLibs,
+  pipewire,
+  pam,
+  curl,
+  libwebp,
+  glib,
+  polkit,
+  librsvg,
+  libqalculate,
+  libxml2,
+  jemalloc,
+  autoAddDriverRunpath,
+  cudaSupport ? config.cudaSupport,
+}:
+
+stdenv.mkDerivation {
+  pname = "noctalia";
+  version = "4.7.7-unstable-2026-06-11";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "noctalia-dev";
+    repo = "noctalia";
+    rev = "7421f80b041e81d6e202a25ade6bfc59d716dd43";
+    hash = "sha256-H+uwJBulU/0Qt+BGUvlyrTPgcdOfojSalklpEuKKD2c=";
+  };
+
+  postPatch = ''
+    # Remove -march=native and -mtune=native for reproducible builds
+    substituteInPlace meson.build --replace-fail "'-march=native', '-mtune=native'," ""
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ]
+  ++ lib.optional cudaSupport autoAddDriverRunpath;
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    libGL
+    libglvnd
+    freetype
+    fontconfig
+    cairo
+    pango
+    harfbuzz
+    libxkbcommon
+    sdbus-cpp_2
+    systemdLibs
+    pipewire
+    pam
+    curl
+    libwebp
+    glib
+    polkit
+    librsvg
+    libqalculate
+    libxml2
+    jemalloc
+  ];
+
+  mesonBuildType = "release";
+
+  ninjaFlags = [ "-v" ];
+
+  meta = {
+    description = "Sleek and minimal desktop shell thoughtfully crafted for Wayland";
+    homepage = "https://github.com/noctalia-dev/noctalia";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      spacedentist
+      kruemmelspalter
+      dtomvan
+    ];
+    mainProgram = "noctalia";
+  };
+}
