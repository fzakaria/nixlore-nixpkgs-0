From: "thtrf" <thtrf@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtrackcad: init at 5.3.1
Date: Fri, 26 Dec 2025 18:49:19 +0000
Message-ID: <474400.patch.93f2f50ab0b9@nixpkgs.nixlore.dev>
In-Reply-To: <474400@nixpkgs.nixlore.dev>
References: <474400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474400/commits/93f2f50ab0b9b2c94135693b2a73a3fd70ad116c
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtrackcad/package.nix | 72 +++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/xt/xtrackcad/package.nix

diff --git a/pkgs/by-name/xt/xtrackcad/package.nix b/pkgs/by-name/xt/xtrackcad/package.nix
new file mode 100644
index 000000000000..e2f42c133d84
--- /dev/null
+++ b/pkgs/by-name/xt/xtrackcad/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  gtk2,
+  pandoc,
+  libsysprof-capture,
+  pcre2,
+  glib,
+  util-linux,
+  libselinux,
+  libsepol,
+  fribidi,
+  libthai,
+  libdatrie,
+  libxdmcp,
+  libdeflate,
+  lerc,
+  xz,
+  zstd,
+  libwebp,
+  inkscape,
+  libzip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xtrackcad";
+  version = "5.3.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/xtrkcad-fork/xtrkcad-source-${finalAttrs.version}GA.tar.gz";
+    hash = "sha256-WwKgNSwj+QsAEQKcfiw/Eqb2d5QlxMR8H3XWuKDbVyw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk2
+    pandoc
+    libsysprof-capture
+    pcre2
+    glib
+    util-linux
+    libselinux
+    libsepol
+    fribidi
+    libthai
+    libdatrie
+    libxdmcp
+    libdeflate
+    lerc
+    xz
+    zstd
+    libwebp
+    inkscape
+    libzip
+  ];
+
+  meta = {
+    description = "Model Railway CAD program";
+    homepage = "https://sourceforge.net/projects/xtrkcad-fork/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ thtrf ];
+    mainProgram = "xtrkcad";
+    platforms = lib.platforms.linux;
+  };
+})
