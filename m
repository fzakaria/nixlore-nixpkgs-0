From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ladspaPlugins: migrate to by-name
Date: Sat, 30 May 2026 13:30:40 +0000
Message-ID: <525957.patch.0b81b1a00abc@nixpkgs.nixlore.dev>
In-Reply-To: <525957@nixpkgs.nixlore.dev>
References: <525957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525957/commits/0b81b1a00abc57ae22788f1d72849d561f98ce52
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 8fc99ff7a4ff7a01e8541358f8505b30b7d6652e)
---
 .../audio/ladspa-plugins/default.nix          | 60 ------------------
 pkgs/by-name/la/ladspaPlugins/package.nix     | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 61 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/audio/ladspa-plugins/default.nix
 create mode 100644 pkgs/by-name/la/ladspaPlugins/package.nix

diff --git a/pkgs/applications/audio/ladspa-plugins/default.nix b/pkgs/applications/audio/ladspa-plugins/default.nix
deleted file mode 100644
index 5f44a883a95a..000000000000
--- a/pkgs/applications/audio/ladspa-plugins/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  automake,
-  fftw,
-  ladspa-header,
-  libxml2,
-  pkg-config,
-  perlPackages,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "swh-plugins";
-  version = "0.4.17";
-
-  src = fetchFromGitHub {
-    owner = "swh";
-    repo = "ladspa";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-eOtIhNcuItREUShI8JRlBVKfMfovpdfIYu+m37v4KLE=";
-  };
-
-  preBuild = ''
-    shopt -s globstar
-    for f in **/Makefile; do
-      substituteInPlace "$f" \
-        --replace-quiet 'ranlib' '${stdenv.cc.targetPrefix}ranlib'
-    done
-    shopt -u globstar
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    perlPackages.perl
-    perlPackages.XMLParser
-    pkg-config
-    perlPackages.perl
-    perlPackages.XMLParser
-  ];
-  buildInputs = [
-    fftw
-    ladspa-header
-    libxml2
-  ];
-
-  postPatch = ''
-    patchShebangs --build . ./metadata/ makestub.pl
-    cp ${automake}/share/automake-*/mkinstalldirs .
-  '';
-
-  meta = {
-    homepage = "http://plugin.org.uk/";
-    description = "LADSPA format audio plugins";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/la/ladspaPlugins/package.nix b/pkgs/by-name/la/ladspaPlugins/package.nix
new file mode 100644
index 000000000000..4f61faacdab6
--- /dev/null
+++ b/pkgs/by-name/la/ladspaPlugins/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  automake,
+  fftwSinglePrec,
+  ladspa-header,
+  libxml2,
+  pkg-config,
+  perlPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swh-plugins";
+  version = "0.4.17";
+
+  src = fetchFromGitHub {
+    owner = "swh";
+    repo = "ladspa";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-eOtIhNcuItREUShI8JRlBVKfMfovpdfIYu+m37v4KLE=";
+  };
+
+  preBuild = ''
+    shopt -s globstar
+    for f in **/Makefile; do
+      substituteInPlace "$f" \
+        --replace-quiet 'ranlib' '${stdenv.cc.targetPrefix}ranlib'
+    done
+    shopt -u globstar
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    perlPackages.perl
+    perlPackages.XMLParser
+    pkg-config
+    perlPackages.perl
+    perlPackages.XMLParser
+  ];
+
+  buildInputs = [
+    fftwSinglePrec
+    ladspa-header
+    libxml2
+  ];
+
+  postPatch = ''
+    patchShebangs --build . ./metadata/ makestub.pl
+    cp ${automake}/share/automake-*/mkinstalldirs .
+  '';
+
+  meta = {
+    homepage = "http://plugin.org.uk/";
+    description = "LADSPA format audio plugins";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 675b7fde2c3d..d05a98f23b33 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9525,10 +9525,6 @@ with pkgs;
     callPackage ../applications/networking/cluster/helm/plugins { }
   );
 
-  ladspaPlugins = callPackage ../applications/audio/ladspa-plugins {
-    fftw = fftwSinglePrec;
-  };
-
   lemonbar = callPackage ../applications/window-managers/lemonbar { };
 
   lemonbar-xft = callPackage ../applications/window-managers/lemonbar/xft.nix { };
