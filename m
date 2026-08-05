From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetype-demos: init at 2.14.3
Date: Wed, 05 Aug 2026 12:26:37 +0000
Message-ID: <549514.patch.fb5624c30ebf@nixpkgs.nixlore.dev>
In-Reply-To: <549514@nixpkgs.nixlore.dev>
References: <549514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549514/commits/fb5624c30ebf4d96fb7b29d689951f3ec2f1b73c
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Demo and diagnostic programs for FreeType (ftview, ftgrid, ftdump,
ftbench, ttdebug, ...).

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/fr/freetype-demos/package.nix | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/fr/freetype-demos/package.nix

diff --git a/pkgs/by-name/fr/freetype-demos/package.nix b/pkgs/by-name/fr/freetype-demos/package.nix
new file mode 100644
index 000000000000..b0c08260c94a
--- /dev/null
+++ b/pkgs/by-name/fr/freetype-demos/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  freetype,
+  zlib,
+  bzip2,
+  brotli,
+  libpng,
+  librsvg,
+  libx11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "freetype-demos";
+  # must match freetype.version: the demos build against the FreeType
+  # source tree of the same release
+  version = "2.14.3";
+
+  src = fetchurl {
+    url = "mirror://savannah/freetype/ft2demos-${finalAttrs.version}.tar.xz";
+    hash = "sha256-GslqBmw5EI8rDMiqgFEG7Sw4FGyJE9wjltwkLpHjVoY=";
+  };
+
+  # Some demos (e.g. ttdebug) need FreeType internal headers, so
+  # upstream builds FreeType as a static meson subproject whose wrap
+  # file fetches git HEAD. Provide the matching release tarball
+  # instead — the wrap download is unavailable in the sandbox.
+  postPatch = ''
+    mkdir -p subprojects/freetype2
+    tar -xf ${freetype.src} -C subprojects/freetype2 --strip-components=1
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    zlib
+    bzip2
+    brotli
+    libpng
+    librsvg
+    libx11
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Demo and diagnostic programs for FreeType (ftview, ftgrid, ftdump, ...)";
+    homepage = "https://www.freetype.org/";
+    changelog = "https://gitlab.freedesktop.org/freetype/freetype-demos/-/raw/VER-${
+      builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+    }/ChangeLog";
+    license = lib.licenses.gpl2Plus; # or the FreeType License (BSD + advertising clause)
+    platforms = lib.platforms.unix;
+    mainProgram = "ftview";
+    maintainers = with lib.maintainers; [ fraggerfox ];
+  };
+})
