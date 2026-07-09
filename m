From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apngasm{,_2}: move to by-name/
Date: Thu, 09 Jul 2026 21:20:27 +0000
Message-ID: <540113.patch.ea2f0aee5c5f@nixpkgs.nixlore.dev>
In-Reply-To: <540113@nixpkgs.nixlore.dev>
References: <540113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540113/commits/ea2f0aee5c5ff0d2ba79a83b410d5f3c3a10263c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/apngasm/2.nix      | 47 ----------------
 .../applications/graphics/apngasm/default.nix | 53 -------------------
 pkgs/by-name/ap/apngasm/package.nix           | 53 +++++++++++++++++++
 pkgs/by-name/ap/apngasm_2/package.nix         | 47 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 --
 5 files changed, 100 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/applications/graphics/apngasm/2.nix
 delete mode 100644 pkgs/applications/graphics/apngasm/default.nix
 create mode 100644 pkgs/by-name/ap/apngasm/package.nix
 create mode 100644 pkgs/by-name/ap/apngasm_2/package.nix

diff --git a/pkgs/applications/graphics/apngasm/2.nix b/pkgs/applications/graphics/apngasm/2.nix
deleted file mode 100644
index 0435ec6236a8..000000000000
--- a/pkgs/applications/graphics/apngasm/2.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  libpng,
-  zlib,
-  zopfli,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "apngasm";
-  version = "2.91";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}-src.zip";
-    stripRoot = false;
-    sha256 = "0qhljqql159xkn1l83vz0q8wvzr7rjz4jnhiy0zn36pgvacg0zn1";
-  };
-
-  buildInputs = [
-    libpng
-    zlib
-    zopfli
-  ];
-
-  postPatch = ''
-    rm -rf libpng zlib zopfli
-  '';
-
-  env.NIX_CFLAGS_LINK = "-lzopfli";
-
-  installPhase = ''
-    install -Dt $out/bin apngasm
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Create highly optimized Animated PNG files from PNG/TGA images";
-    mainProgram = "apngasm";
-    homepage = "https://apngasm.sourceforge.net/";
-    license = lib.licenses.zlib;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-
-}
diff --git a/pkgs/applications/graphics/apngasm/default.nix b/pkgs/applications/graphics/apngasm/default.nix
deleted file mode 100644
index 2b13f38498cd..000000000000
--- a/pkgs/applications/graphics/apngasm/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  boost,
-  libpng,
-  zlib,
-}:
-
-stdenv.mkDerivation {
-  pname = "apngasm";
-  version = "3.1.10";
-
-  src = fetchFromGitHub {
-    owner = "apngasm";
-    repo = "apngasm";
-    rev = "f105b2d6024ef3113bb407d68e27e476a17fa998";
-    sha256 = "sha256-lTk2sTllKHRUaWPPEkC4qU5K10oRaLrdWBgN4MUGKeo=";
-  };
-
-  patches = [
-    # Fix parallel build and avoid static linking of binary.
-    (fetchpatch {
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-gfx/apngasm/files/apngasm-3.1.10-static.patch?id=45fd0cde71ca2ae0e7e38ab67400d84b86b593d7";
-      sha256 = "sha256-eKthgInWxXEqN5PupvVf9wVQDElxsPYRFXT7pMc6vIU=";
-    })
-    # Boost 1.89+ removed the boost_system CMake component
-    (fetchpatch {
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-gfx/apngasm/files/apngasm-3.1.10-boost-1.89.patch?id=87e57d47db8c7c68acb2dec534e70015d8b1d61e";
-      sha256 = "sha256-92oie9owUYP8a1hrJsFCRk8QI4AjTzMXTe+frlmbIuE=";
-    })
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    boost
-    libpng
-    zlib
-  ];
-
-  meta = {
-    description = "Create an APNG from multiple PNG files";
-    homepage = "https://github.com/apngasm/apngasm";
-    license = lib.licenses.zlib;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "apngasm";
-  };
-
-}
diff --git a/pkgs/by-name/ap/apngasm/package.nix b/pkgs/by-name/ap/apngasm/package.nix
new file mode 100644
index 000000000000..2b13f38498cd
--- /dev/null
+++ b/pkgs/by-name/ap/apngasm/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  boost,
+  libpng,
+  zlib,
+}:
+
+stdenv.mkDerivation {
+  pname = "apngasm";
+  version = "3.1.10";
+
+  src = fetchFromGitHub {
+    owner = "apngasm";
+    repo = "apngasm";
+    rev = "f105b2d6024ef3113bb407d68e27e476a17fa998";
+    sha256 = "sha256-lTk2sTllKHRUaWPPEkC4qU5K10oRaLrdWBgN4MUGKeo=";
+  };
+
+  patches = [
+    # Fix parallel build and avoid static linking of binary.
+    (fetchpatch {
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-gfx/apngasm/files/apngasm-3.1.10-static.patch?id=45fd0cde71ca2ae0e7e38ab67400d84b86b593d7";
+      sha256 = "sha256-eKthgInWxXEqN5PupvVf9wVQDElxsPYRFXT7pMc6vIU=";
+    })
+    # Boost 1.89+ removed the boost_system CMake component
+    (fetchpatch {
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-gfx/apngasm/files/apngasm-3.1.10-boost-1.89.patch?id=87e57d47db8c7c68acb2dec534e70015d8b1d61e";
+      sha256 = "sha256-92oie9owUYP8a1hrJsFCRk8QI4AjTzMXTe+frlmbIuE=";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    boost
+    libpng
+    zlib
+  ];
+
+  meta = {
+    description = "Create an APNG from multiple PNG files";
+    homepage = "https://github.com/apngasm/apngasm";
+    license = lib.licenses.zlib;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "apngasm";
+  };
+
+}
diff --git a/pkgs/by-name/ap/apngasm_2/package.nix b/pkgs/by-name/ap/apngasm_2/package.nix
new file mode 100644
index 000000000000..0435ec6236a8
--- /dev/null
+++ b/pkgs/by-name/ap/apngasm_2/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  libpng,
+  zlib,
+  zopfli,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "apngasm";
+  version = "2.91";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/${pname}/${pname}-${version}-src.zip";
+    stripRoot = false;
+    sha256 = "0qhljqql159xkn1l83vz0q8wvzr7rjz4jnhiy0zn36pgvacg0zn1";
+  };
+
+  buildInputs = [
+    libpng
+    zlib
+    zopfli
+  ];
+
+  postPatch = ''
+    rm -rf libpng zlib zopfli
+  '';
+
+  env.NIX_CFLAGS_LINK = "-lzopfli";
+
+  installPhase = ''
+    install -Dt $out/bin apngasm
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Create highly optimized Animated PNG files from PNG/TGA images";
+    mainProgram = "apngasm";
+    homepage = "https://apngasm.sourceforge.net/";
+    license = lib.licenses.zlib;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc70e4476e16..749c3dbe0529 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8502,9 +8502,6 @@ with pkgs;
   );
   android-studio-for-platform = androidStudioForPlatformPackages.stable;
 
-  apngasm = callPackage ../applications/graphics/apngasm { };
-  apngasm_2 = callPackage ../applications/graphics/apngasm/2.nix { };
-
   arelle = with python3Packages; toPythonApplication arelle;
 
   astroid = callPackage ../applications/networking/mailreaders/astroid {
