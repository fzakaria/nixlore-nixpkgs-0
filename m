From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ladspaPlugins: migrate to by-name
Date: Sun, 31 May 2026 13:58:54 +0000
Message-ID: <526371.patch.9c964793b047@nixpkgs.nixlore.dev>
In-Reply-To: <526371@nixpkgs.nixlore.dev>
References: <526371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526371/commits/9c964793b04756f504effd936abbbb778dff12ac
X-GitHub-Login: phanirithvij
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
index 09c85aeb5a19..7d7d9d566c6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9466,10 +9466,6 @@ with pkgs;
     callPackage ../applications/networking/cluster/helm/plugins { }
   );
 
-  ladspaPlugins = callPackage ../applications/audio/ladspa-plugins {
-    fftw = fftwSinglePrec;
-  };
-
   libreoffice-bin = callPackage ../applications/office/libreoffice/darwin { };
 
   libreoffice = hiPrio libreoffice-still;
