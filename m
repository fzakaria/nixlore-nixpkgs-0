From: "0rgl" <30941756+0rgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordend: init at 0.14.0
Date: Thu, 03 Dec 2026 13:32:39 +0000
Message-ID: <597060.patch.bdde68b9b54c@nixpkgs.nixlore.dev>
In-Reply-To: <597060@nixpkgs.nixlore.dev>
References: <597060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597060/commits/bdde68b9b54ce691564db360bb703f3529e81d94
X-GitHub-Login: 0rgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nordend/package.nix | 99 +++++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/no/nordend/package.nix

diff --git a/pkgs/by-name/no/nordend/package.nix b/pkgs/by-name/no/nordend/package.nix
new file mode 100644
index 000000000000..7e2f149d698c
--- /dev/null
+++ b/pkgs/by-name/no/nordend/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gettext,
+  ninja,
+  pkg-config,
+  makeWrapper,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libGL,
+  libxkbcommon,
+  harfbuzz,
+  freetype,
+  fontconfig,
+  tomlplusplus,
+  libwebp,
+  libjxl,
+  lcms2,
+  pcre2,
+  zlib,
+  sdbus-cpp_2,
+  doctest,
+  shared-mime-info,
+  hicolor-icon-theme,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nordend";
+  version = "0.14.0";
+
+  src = fetchFromGitHub {
+    owner = "0rgl";
+    repo = "nordend-fm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pWB65svugIOE4CidIWbcgTduIEI6S3HzRGI/yb1M15g=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    ninja
+    pkg-config
+    wayland-scanner
+    makeWrapper
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    wayland-scanner
+    libGL
+    libxkbcommon
+    harfbuzz
+    freetype
+    fontconfig
+    tomlplusplus
+    libwebp
+    libjxl
+    lcms2
+    pcre2
+    zlib
+    sdbus-cpp_2
+  ];
+
+  checkInputs = [
+    doctest
+    shared-mime-info
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "NORDEND_WERROR" false)
+    (lib.cmakeBool "NORDEND_BUILD_TESTS" true)
+  ];
+
+  doCheck = true;
+
+  postFixup = ''
+    wrapProgram $out/bin/nordend \
+      --suffix XDG_DATA_DIRS : ${shared-mime-info}/share:${hicolor-icon-theme}/share
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, native file manager for Wayland, made for photographers";
+    homepage = "https://github.com/0rgl/nordend-fm";
+    changelog = "https://github.com/0rgl/nordend-fm/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "nordend";
+  };
+})
