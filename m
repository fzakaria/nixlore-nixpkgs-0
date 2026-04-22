From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guitarix-vst: init at 0.5
Date: Wed, 22 Apr 2026 20:09:07 +0000
Message-ID: <512511.patch.5d116eb686e5@nixpkgs.nixlore.dev>
In-Reply-To: <512511@nixpkgs.nixlore.dev>
References: <512511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512511/commits/5d116eb686e57fdbe38a4dd123b82ee2a407dcd8
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guitarix-vst/package.nix | 76 ++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/gu/guitarix-vst/package.nix

diff --git a/pkgs/by-name/gu/guitarix-vst/package.nix b/pkgs/by-name/gu/guitarix-vst/package.nix
new file mode 100644
index 000000000000..27eb994a4f8a
--- /dev/null
+++ b/pkgs/by-name/gu/guitarix-vst/package.nix
@@ -0,0 +1,76 @@
+{
+  alsa-lib,
+  avahi,
+  boost,
+  curl,
+  fetchFromGitHub,
+  fftwFloat,
+  freetype,
+  glib,
+  glibmm,
+  lib,
+  libsndfile,
+  libx11,
+  libxcursor,
+  libxext,
+  libxinerama,
+  libxrandr,
+  lilv,
+  ncurses,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guitarix-vst";
+  version = "0.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "brummer10";
+    repo = "guitarix.vst";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SuKPTdYt9sFAZGFsf5P6nl4lzTOirOTOeRoCJEMH76w=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace Builds/LinuxMakefile/Makefile \
+      --replace-fail '$(shell arch)' '${stdenv.hostPlatform.uname.processor}'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    ncurses
+  ];
+
+  buildInputs = [
+    alsa-lib
+    avahi
+    boost
+    curl
+    fftwFloat
+    freetype
+    glib
+    glibmm
+    libx11
+    libxcursor
+    libxext
+    libxinerama
+    libxrandr
+    lilv
+    libsndfile
+  ];
+
+  installFlags = [ "JUCE_VST3DESTDIR=${placeholder "out"}/lib/vst3" ];
+
+  meta = {
+    description = "Versatile (guitar) amplifier VST3 plugin";
+    homepage = "https://github.com/brummer10/guitarix.vst";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.eymeric ];
+    platforms = lib.platforms.linux;
+  };
+})
