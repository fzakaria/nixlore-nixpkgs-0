From: "Ayush Thoren" <ayushthoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qaseprite: init at 1.0.3
Date: Thu, 27 Aug 2026 02:14:48 +0000
Message-ID: <556893.patch.999d99a34f01@nixpkgs.nixlore.dev>
In-Reply-To: <556893@nixpkgs.nixlore.dev>
References: <556893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556893/commits/999d99a34f01b221d8c816697a8300355ef7571b
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qa/qaseprite/package.nix | 66 +++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/qa/qaseprite/package.nix

diff --git a/pkgs/by-name/qa/qaseprite/package.nix b/pkgs/by-name/qa/qaseprite/package.nix
new file mode 100644
index 000000000000..8152aada84bb
--- /dev/null
+++ b/pkgs/by-name/qa/qaseprite/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchzip,
+  freetype,
+  harfbuzz,
+  libxcursor,
+  libxi,
+  libpng,
+  libsForQt5,
+  ninja,
+  pixman,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qaseprite";
+  version = "1.0.3";
+
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/mapeditor/qaseprite/releases/download/${finalAttrs.version}/qaseprite-${finalAttrs.version}-source.tar.gz";
+    hash = "sha256-plRmszRdGISL0Iu59Dh8JlmfTIwcJt/TjoBy8wfPLPA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    freetype
+    harfbuzz
+    libxcursor
+    libxi
+    libpng
+    libsForQt5.qtbase
+    pixman
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_CCACHE" false)
+    (lib.cmakeBool "USE_SHARED_ZLIB" true)
+    (lib.cmakeBool "USE_SHARED_LIBPNG" true)
+    (lib.cmakeBool "USE_SHARED_PIXMAN" true)
+    (lib.cmakeBool "USE_SHARED_FREETYPE" true)
+    (lib.cmakeBool "USE_SHARED_HARFBUZZ" true)
+    (lib.cmakeFeature "HARFBUZZ_INCLUDE_DIRS" "${lib.getDev harfbuzz}/include/harfbuzz")
+    (lib.cmakeFeature "QT_PLUGIN_PATH" "${placeholder "out"}/${libsForQt5.qtbase.qtPluginPrefix}")
+  ];
+
+  dontWrapQtApps = true;
+
+  strictDeps = true;
+
+  meta = {
+    description = "Qt image format plugin for reading Aseprite images";
+    homepage = "https://github.com/mapeditor/qaseprite";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ayushthoren ];
+    platforms = lib.platforms.linux;
+  };
+})
