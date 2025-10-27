From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhhyou-plugins: init at 0.67.0
Date: Mon, 27 Oct 2025 10:41:45 +0000
Message-ID: <456155.patch.34cb8d1d0948@nixpkgs.nixlore.dev>
In-Reply-To: <456155@nixpkgs.nixlore.dev>
References: <456155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456155/commits/34cb8d1d09482bb8a8ce1ff2dbe6078a8df02b11
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhhyou-plugins/package.nix | 84 ++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/uh/uhhyou-plugins/package.nix

diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
new file mode 100644
index 000000000000..b6f8ad14779d
--- /dev/null
+++ b/pkgs/by-name/uh/uhhyou-plugins/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  writableTmpDirAsHomeHook,
+  cairo,
+  fontconfig,
+  freetype,
+  libxcb,
+  xcbutil,
+  xorg,
+  xcbutilkeysyms,
+  libxkbcommon,
+  libX11,
+  libXrandr,
+  libXinerama,
+  libXcursor,
+  pango,
+  gtkmm3,
+  sqlite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "uhhyou-plugins";
+  version = "0.67.0";
+  src = fetchFromGitHub {
+    owner = "ryukau";
+    repo = "VSTPlugins";
+    rev = "UhhyouPlugins${finalAttrs.version}";
+    hash = "sha256-8YGfcnWkOQwwq6m3510GPpZu6UbDmVi3K/dOGLrAnhM=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    cairo
+    fontconfig
+    freetype
+    libxcb
+    xcbutil
+    xorg.xcbutilcursor
+    xcbutilkeysyms
+    libxkbcommon
+    libX11
+    libXrandr
+    libXinerama
+    libXcursor
+    pango
+    gtkmm3
+    sqlite
+  ];
+
+  postPatch = ''
+    # see: https://github.com/ryukau/VSTPlugins/blob/master/build_instruction.md#linux-ubuntu
+    patch -p1 -d lib/vst3sdk/vstgui4 < ci/linux_patch/cairographicscontext.patch
+    patchShebangs lib/vst3sdk/vstgui4/vstgui/uidescription/editing/createuidescdata.sh
+  '';
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/vst3
+    cp -r VST3/Release/*.vst3 $out/lib/vst3/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Collection of VST3 audio synthesis and processing plugins.";
+    homepage = "https://ryukau.github.io/VSTPlugins/";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ magnetophon ];
+  };
+})
