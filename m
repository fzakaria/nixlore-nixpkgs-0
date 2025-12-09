From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] guglielmo: migrate to pkgs/by-name
Date: Tue, 09 Dec 2025 03:32:44 +0000
Message-ID: <469165.patch.3ed41beefa53@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/3ed41beefa53a9b66791a98259609fdabc812bc6
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/guglielmo/default.nix | 64 -------------------
 pkgs/by-name/gu/guglielmo/package.nix         | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/radio/guglielmo/default.nix
 create mode 100644 pkgs/by-name/gu/guglielmo/package.nix

diff --git a/pkgs/applications/radio/guglielmo/default.nix b/pkgs/applications/radio/guglielmo/default.nix
deleted file mode 100644
index e1a81e9b40f1..000000000000
--- a/pkgs/applications/radio/guglielmo/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  airspy,
-  rtl-sdr,
-  fdk_aac,
-  faad2,
-  fftwFloat,
-  libsndfile,
-  libsamplerate,
-  portaudio,
-  qtmultimedia,
-  qwt,
-}:
-
-mkDerivation rec {
-  pname = "guglielmo";
-  version = "0.5";
-
-  src = fetchFromGitHub {
-    owner = "marcogrecopriolo";
-    repo = "guglielmo";
-    rev = "v${version}";
-    sha256 = "sha256-W+KTwtxbTDrtONmkw95gXT28n3k9KS364WOzLLJdGLM=";
-  };
-
-  postInstall = ''
-    mv $out/linux-bin $out/bin
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    airspy
-    rtl-sdr
-    fdk_aac
-    faad2
-    fftwFloat
-    libsndfile
-    libsamplerate
-    portaudio
-    qtmultimedia
-    qwt
-  ];
-
-  postFixup = ''
-    # guglielmo opens SDR libraries at run time
-    patchelf --add-rpath "${airspy}/lib:${rtl-sdr}/lib" $out/bin/.guglielmo-wrapped
-  '';
-
-  meta = with lib; {
-    description = "Qt based FM / Dab tuner";
-    mainProgram = "guglielmo";
-    homepage = "https://github.com/marcogrecopriolo/guglielmo";
-    license = licenses.gpl2Only;
-    maintainers = [ maintainers.markuskowa ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gu/guglielmo/package.nix b/pkgs/by-name/gu/guglielmo/package.nix
new file mode 100644
index 000000000000..513c244f6ca8
--- /dev/null
+++ b/pkgs/by-name/gu/guglielmo/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  airspy,
+  rtl-sdr,
+  fdk_aac,
+  faad2,
+  fftwFloat,
+  libsForQt5,
+  libsndfile,
+  libsamplerate,
+  portaudio,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guglielmo";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "marcogrecopriolo";
+    repo = "guglielmo";
+    rev = "v${version}";
+    sha256 = "sha256-W+KTwtxbTDrtONmkw95gXT28n3k9KS364WOzLLJdGLM=";
+  };
+
+  postInstall = ''
+    mv $out/linux-bin $out/bin
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    airspy
+    rtl-sdr
+    fdk_aac
+    faad2
+    fftwFloat
+    libsndfile
+    libsamplerate
+    portaudio
+    libsForQt5.qtmultimedia
+    libsForQt5.qwt
+  ];
+
+  postFixup = ''
+    # guglielmo opens SDR libraries at run time
+    patchelf --add-rpath "${airspy}/lib:${rtl-sdr}/lib" $out/bin/.guglielmo-wrapped
+  '';
+
+  meta = with lib; {
+    description = "Qt based FM / Dab tuner";
+    mainProgram = "guglielmo";
+    homepage = "https://github.com/marcogrecopriolo/guglielmo";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.markuskowa ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25ef040566e7..1c016abf7744 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1622,8 +1622,6 @@ with pkgs;
 
   go2tv-lite = go2tv.override { withGui = false; };
 
-  guglielmo = libsForQt5.callPackage ../applications/radio/guglielmo { };
-
   hinit = haskell.lib.compose.justStaticExecutables haskellPackages.hinit;
 
   hwi = with python3Packages; toPythonApplication hwi;
