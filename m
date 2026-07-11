From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] timbreid: move to by-name/
Date: Sat, 11 Jul 2026 21:55:20 +0000
Message-ID: <540871.patch.83b664637e9c@nixpkgs.nixlore.dev>
In-Reply-To: <540871@nixpkgs.nixlore.dev>
References: <540871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540871/commits/83b664637e9c6dc9ee25ea174f88aa83c141f1e2
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/pd-plugins/timbreid/default.nix     | 56 -------------------
 pkgs/by-name/ti/timbreid/package.nix          | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 56 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/applications/audio/pd-plugins/timbreid/default.nix
 create mode 100644 pkgs/by-name/ti/timbreid/package.nix

diff --git a/pkgs/applications/audio/pd-plugins/timbreid/default.nix b/pkgs/applications/audio/pd-plugins/timbreid/default.nix
deleted file mode 100644
index 83b29d1e6f7f..000000000000
--- a/pkgs/applications/audio/pd-plugins/timbreid/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  puredata,
-  fftw,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "0.7.0";
-  pname = "timbreid";
-
-  src = fetchurl {
-    url = "http://williambrent.conflations.com/pd/timbreID-${finalAttrs.version}-src.zip";
-    sha256 = "14k2xk5zrzrw1zprdbwx45hrlc7ck8vq4drpd3l455i5r8yk4y6b";
-  };
-
-  nativeBuildInputs = [ unzip ];
-  buildInputs = [
-    puredata
-    fftw
-  ];
-
-  unpackPhase = ''
-    mkdir source
-    cd source
-    unzip $src
-  '';
-
-  buildPhase = ''
-    make tIDLib.o all
-  '';
-
-  installPhase = ''
-    mkdir -p $out/
-    cp -r *.pd $out/
-    cp -r *.pd_linux $out/
-    cp -r audio/ $out/
-    cp -r data/ $out/
-    cp -r doc/ $out/
-  '';
-
-  postFixup = ''
-    mv $out/share/doc/ $out/
-    rm -rf $out/share/
-  '';
-
-  meta = {
-    description = "Collection of audio feature analysis externals for puredata";
-    homepage = "http://williambrent.conflations.com/pages/research.html";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ti/timbreid/package.nix b/pkgs/by-name/ti/timbreid/package.nix
new file mode 100644
index 000000000000..b9829d5c216b
--- /dev/null
+++ b/pkgs/by-name/ti/timbreid/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  puredata,
+  fftwSinglePrec,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "0.7.0";
+  pname = "timbreid";
+
+  src = fetchurl {
+    url = "http://williambrent.conflations.com/pd/timbreID-${finalAttrs.version}-src.zip";
+    sha256 = "14k2xk5zrzrw1zprdbwx45hrlc7ck8vq4drpd3l455i5r8yk4y6b";
+  };
+
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [
+    puredata
+    fftwSinglePrec
+  ];
+
+  unpackPhase = ''
+    mkdir source
+    cd source
+    unzip $src
+  '';
+
+  buildPhase = ''
+    make tIDLib.o all
+  '';
+
+  installPhase = ''
+    mkdir -p $out/
+    cp -r *.pd $out/
+    cp -r *.pd_linux $out/
+    cp -r audio/ $out/
+    cp -r data/ $out/
+    cp -r doc/ $out/
+  '';
+
+  postFixup = ''
+    mv $out/share/doc/ $out/
+    rm -rf $out/share/
+  '';
+
+  meta = {
+    description = "Collection of audio feature analysis externals for puredata";
+    homepage = "http://williambrent.conflations.com/pages/research.html";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc70e4476e16..024b739e834d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9586,10 +9586,6 @@ with pkgs;
     versionSuffix = "esr";
   };
 
-  timbreid = callPackage ../applications/audio/pd-plugins/timbreid {
-    fftw = fftwSinglePrec;
-  };
-
   inherit
     ({
       timeshift-unwrapped = callPackage ../applications/backup/timeshift/unwrapped.nix { };
