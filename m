From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luciole: init at 1.1.0
Date: Tue, 17 Nov 2026 20:03:23 +0000
Message-ID: <589626.patch.466de99114a3@nixpkgs.nixlore.dev>
In-Reply-To: <589626@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626/commits/466de99114a38062999372499855ad43ac8b4336
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luciole/package.nix | 130 ++++++++++++++++++++++++++++
 1 file changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/lu/luciole/package.nix

diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
new file mode 100644
index 000000000000..005a9ae1bbdb
--- /dev/null
+++ b/pkgs/by-name/lu/luciole/package.nix
@@ -0,0 +1,130 @@
+# Adapted from upstream packaging: https://github.com/noctalia-dev/luciole/blob/v1.0.0/nix/package.nix
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  python3Minimal,
+  wayland-scanner,
+  wayland,
+  wayland-protocols,
+  libglvnd,
+  libxkbcommon,
+  freetype,
+  fontconfig,
+  cairo,
+  glib,
+  glib-networking,
+  gsettings-desktop-schemas,
+  shared-mime-info,
+  curl,
+  libxml2,
+  pango,
+  harfbuzz,
+  libpng,
+  libarchive,
+  xz,
+  acl,
+  libwebp,
+  librsvg,
+  gdk-pixbuf,
+  stb,
+  ffmpeg,
+  ffmpegthumbnailer,
+  poppler-utils,
+  _7zz,
+  bat,
+  nlohmann_json,
+  tomlplusplus,
+  autoAddDriverRunpath,
+  wrapGAppsHook4,
+  xdg-terminal-exec,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "luciole";
+  version = "1.1.0";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "noctalia-dev";
+    repo = "luciole";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xAcx7kw0XKDF33/76PbunuN19CEMWNm08Wsde/cvU48=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3Minimal
+    wayland-scanner
+    autoAddDriverRunpath
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    libglvnd
+    libxkbcommon
+    freetype
+    fontconfig
+    cairo
+    glib
+    curl
+    libxml2
+    pango
+    harfbuzz
+    libpng
+    libarchive
+    xz
+    acl
+    libwebp
+    gdk-pixbuf
+    librsvg
+    stb
+    nlohmann_json
+    tomlplusplus
+    glib-networking
+    gsettings-desktop-schemas
+    shared-mime-info
+  ];
+
+  mesonBuildType = "release";
+
+  mesonFlags = [
+    (lib.mesonBool "b_lto" false)
+    (lib.mesonOption "tests" "disabled")
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --suffix PATH : "${
+        lib.makeBinPath [
+          xdg-terminal-exec
+          ffmpeg
+          ffmpegthumbnailer
+          poppler-utils
+          _7zz
+          bat
+        ]
+      }"
+    )
+  '';
+
+  meta = {
+    description = "Native Wayland file manager using Noctalia rendering and controls";
+    homepage = "https://github.com/noctalia-dev/luciole";
+    changelog = "https://noctalia.dev/changelogs/luciole/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      cleboost
+      pyrox0
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "luciole";
+  };
+})
