From: "Luke Elsdon" <luke.elsdon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xtrkcad: init at 5.3.1
Date: Thu, 09 Apr 2026 20:34:17 +0000
Message-ID: <508421.patch.1400684a5588@nixpkgs.nixlore.dev>
In-Reply-To: <508421@nixpkgs.nixlore.dev>
References: <508421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508421/commits/1400684a5588d52383082fcd22ca7e3c4e31c4f1
X-GitHub-Login: Luke-Elsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtrkcad/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/xt/xtrkcad/package.nix

diff --git a/pkgs/by-name/xt/xtrkcad/package.nix b/pkgs/by-name/xt/xtrkcad/package.nix
new file mode 100644
index 000000000000..77540299d584
--- /dev/null
+++ b/pkgs/by-name/xt/xtrkcad/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchhg,
+  mercurial,
+  cmake,
+  libgcc,
+  pkg-config,
+  gtk2,
+  libzip,
+  libnxml,
+  inkscape,
+  doxygen,
+  pandoc,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xtrkcad";
+  version = "5.3.1";
+
+  src = fetchhg {
+    url = "http://hg.code.sf.net/p/xtrkcad-fork/xtrkcad";
+    hash = "sha256-QtR122kC+Nqo5shw3xE/8nrHTBSgdBGLt5xBKTs5+KE=";
+  };
+
+  buildInputs = [
+    cmake
+    mercurial
+    libgcc
+    pkg-config
+    inkscape
+    gtk2
+    libzip
+    libnxml
+    inkscape
+    doxygen
+    pandoc
+  ];
+
+  meta = {
+    homepage = "https://sourceforge.net/projects/xtrkcad-fork/";
+    description = "Model Railway CAD program ";
+    mainProgram = "xtrkcad";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+  };
+})
