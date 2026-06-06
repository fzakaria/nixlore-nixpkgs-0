From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {m17n_lib,libotf}: move to by-name
Date: Sat, 06 Jun 2026 18:56:15 +0000
Message-ID: <528899.patch.729032866133@nixpkgs.nixlore.dev>
In-Reply-To: <528899@nixpkgs.nixlore.dev>
References: <528899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528899/commits/729032866133cbac277ff12ef63ad576691e628e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6d1e3a272e5071953f107c1b1c3f4c126f6ae733)
---
 pkgs/by-name/li/libotf/package.nix           | 70 ++++++++++++++++++++
 pkgs/by-name/m1/m17n_lib/package.nix         | 36 ++++++++++
 pkgs/tools/inputmethods/m17n-lib/default.nix | 36 ----------
 pkgs/tools/inputmethods/m17n-lib/otf.nix     | 70 --------------------
 pkgs/top-level/all-packages.nix              |  4 --
 5 files changed, 106 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/by-name/li/libotf/package.nix
 create mode 100644 pkgs/by-name/m1/m17n_lib/package.nix
 delete mode 100644 pkgs/tools/inputmethods/m17n-lib/default.nix
 delete mode 100644 pkgs/tools/inputmethods/m17n-lib/otf.nix

diff --git a/pkgs/by-name/li/libotf/package.nix b/pkgs/by-name/li/libotf/package.nix
new file mode 100644
index 000000000000..e25704c14b21
--- /dev/null
+++ b/pkgs/by-name/li/libotf/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  autoreconfHook,
+  libxaw,
+  freetype,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libotf";
+  version = "0.9.16";
+
+  src = fetchurl {
+    url = "mirror://savannah/m17n/${pname}-${version}.tar.gz";
+    sha256 = "0sq6g3xaxw388akws6qrllp3kp2sxgk2dv4j79k6mm52rnihrnv8";
+  };
+
+  patches = [
+    # https://salsa.debian.org/debian/libotf/-/tree/master/debian/patches
+    # Fix cross-compilation
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/libotf/-/raw/1be04cedf887720eb8f5efb3594dc2cefd96b1f1/debian/patches/0002-use-pkg-config-not-freetype-config.patch";
+      sha256 = "sha256-VV9iGoNWIEie6UiLLTJBD+zxpvj0acgqkcBeAN1V6Kc=";
+    })
+    # these 2 are required by the above patch
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/libotf/-/raw/1be04cedf887720eb8f5efb3594dc2cefd96b1f1/debian/patches/0001-do-not-add-flags-for-required-packages-to-pc-file.patch";
+      sha256 = "sha256-3kzqNPAHNVJQ1F4fyifq3AqLdChWli/k7wOq+ha+iDs=";
+    })
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/libotf/-/raw/1be04cedf887720eb8f5efb3594dc2cefd96b1f1/debian/patches/0001-libotf-config-modify-to-support-multi-arch.patch";
+      sha256 = "sha256-SUlI87h+MtYWWtrAegzAnSds8JhxZwTJltDcj/se/Qc=";
+    })
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    libxaw
+    freetype
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  postInstall = ''
+    mkdir -p $dev/bin
+    mv $out/bin/libotf-config $dev/bin/
+    substituteInPlace $dev/bin/libotf-config \
+      --replace "pkg-config" "${pkg-config}/bin/pkg-config"
+  '';
+
+  meta = {
+    homepage = "https://www.nongnu.org/m17n/";
+    description = "Multilingual text processing library (libotf)";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ bendlas ];
+  };
+}
diff --git a/pkgs/by-name/m1/m17n_lib/package.nix b/pkgs/by-name/m1/m17n_lib/package.nix
new file mode 100644
index 000000000000..964194228b34
--- /dev/null
+++ b/pkgs/by-name/m1/m17n_lib/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  m17n_db,
+  autoreconfHook,
+  pkg-config,
+}:
+stdenv.mkDerivation rec {
+  pname = "m17n-lib";
+  version = "1.8.6";
+
+  src = fetchurl {
+    url = "mirror://savannah/m17n/${pname}-${version}.tar.gz";
+    hash = "sha256-cSn+O3rVAPiLivhgXvB7lsh6deyYamlf/8CkCfRKfIY=";
+  };
+
+  strictDeps = true;
+
+  # reconf needed to successfully cross-compile
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    # requires m17n-db tool at build time
+    m17n_db
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://www.nongnu.org/m17n/";
+    description = "Multilingual text processing library (runtime)";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/inputmethods/m17n-lib/default.nix b/pkgs/tools/inputmethods/m17n-lib/default.nix
deleted file mode 100644
index 964194228b34..000000000000
--- a/pkgs/tools/inputmethods/m17n-lib/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  m17n_db,
-  autoreconfHook,
-  pkg-config,
-}:
-stdenv.mkDerivation rec {
-  pname = "m17n-lib";
-  version = "1.8.6";
-
-  src = fetchurl {
-    url = "mirror://savannah/m17n/${pname}-${version}.tar.gz";
-    hash = "sha256-cSn+O3rVAPiLivhgXvB7lsh6deyYamlf/8CkCfRKfIY=";
-  };
-
-  strictDeps = true;
-
-  # reconf needed to successfully cross-compile
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    # requires m17n-db tool at build time
-    m17n_db
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://www.nongnu.org/m17n/";
-    description = "Multilingual text processing library (runtime)";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/tools/inputmethods/m17n-lib/otf.nix b/pkgs/tools/inputmethods/m17n-lib/otf.nix
deleted file mode 100644
index e25704c14b21..000000000000
--- a/pkgs/tools/inputmethods/m17n-lib/otf.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  autoreconfHook,
-  libxaw,
-  freetype,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libotf";
-  version = "0.9.16";
-
-  src = fetchurl {
-    url = "mirror://savannah/m17n/${pname}-${version}.tar.gz";
-    sha256 = "0sq6g3xaxw388akws6qrllp3kp2sxgk2dv4j79k6mm52rnihrnv8";
-  };
-
-  patches = [
-    # https://salsa.debian.org/debian/libotf/-/tree/master/debian/patches
-    # Fix cross-compilation
-    (fetchpatch {
-      url = "https://salsa.debian.org/debian/libotf/-/raw/1be04cedf887720eb8f5efb3594dc2cefd96b1f1/debian/patches/0002-use-pkg-config-not-freetype-config.patch";
-      sha256 = "sha256-VV9iGoNWIEie6UiLLTJBD+zxpvj0acgqkcBeAN1V6Kc=";
-    })
-    # these 2 are required by the above patch
-    (fetchpatch {
-      url = "https://salsa.debian.org/debian/libotf/-/raw/1be04cedf887720eb8f5efb3594dc2cefd96b1f1/debian/patches/0001-do-not-add-flags-for-required-packages-to-pc-file.patch";
-      sha256 = "sha256-3kzqNPAHNVJQ1F4fyifq3AqLdChWli/k7wOq+ha+iDs=";
-    })
-    (fetchpatch {
-      url = "https://salsa.debian.org/debian/libotf/-/raw/1be04cedf887720eb8f5efb3594dc2cefd96b1f1/debian/patches/0001-libotf-config-modify-to-support-multi-arch.patch";
-      sha256 = "sha256-SUlI87h+MtYWWtrAegzAnSds8JhxZwTJltDcj/se/Qc=";
-    })
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    libxaw
-    freetype
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  postInstall = ''
-    mkdir -p $dev/bin
-    mv $out/bin/libotf-config $dev/bin/
-    substituteInPlace $dev/bin/libotf-config \
-      --replace "pkg-config" "${pkg-config}/bin/pkg-config"
-  '';
-
-  meta = {
-    homepage = "https://www.nongnu.org/m17n/";
-    description = "Multilingual text processing library (libotf)";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ bendlas ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46c45b52ff7f..80a79f7e32fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1955,10 +1955,6 @@ with pkgs;
     libsbsms_2_3_0
     ;
 
-  m17n_lib = callPackage ../tools/inputmethods/m17n-lib { };
-
-  libotf = callPackage ../tools/inputmethods/m17n-lib/otf.nix { };
-
   skkDictionaries = recurseIntoAttrs (callPackages ../tools/inputmethods/skk/skk-dicts { });
 
   ibus = callPackage ../tools/inputmethods/ibus { };
