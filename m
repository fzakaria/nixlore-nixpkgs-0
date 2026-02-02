From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cd-hit: migrate to by-name, move override
Date: Mon, 02 Feb 2026 22:34:22 +0000
Message-ID: <486395.patch.e63f2bec4611@nixpkgs.nixlore.dev>
In-Reply-To: <486395@nixpkgs.nixlore.dev>
References: <486395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486395/commits/e63f2bec4611fbae5d4bfc0509652e98da4cd0c6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/cd-hit/default.nix        | 54 -------------------
 pkgs/by-name/cd/cd-hit/package.nix            | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 54 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/cd-hit/default.nix
 create mode 100644 pkgs/by-name/cd/cd-hit/package.nix

diff --git a/pkgs/applications/science/biology/cd-hit/default.nix b/pkgs/applications/science/biology/cd-hit/default.nix
deleted file mode 100644
index 0e3e4cd40750..000000000000
--- a/pkgs/applications/science/biology/cd-hit/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  zlib,
-  perl,
-  perlPackages,
-  openmp,
-}:
-
-stdenv.mkDerivation rec {
-  version = "4.8.1";
-  pname = "cd-hit";
-
-  src = fetchFromGitHub {
-    owner = "weizhongli";
-    repo = "cdhit";
-    rev = "V${version}";
-    sha256 = "032nva6iiwmw59gjipm1mv0xlcckhxsf45mc2qbnv19lbis0q22i";
-  };
-
-  propagatedBuildInputs = [
-    perl
-    perlPackages.TextNSP
-    perlPackages.ImageMagick
-  ];
-
-  nativeBuildInputs = [
-    zlib
-    makeWrapper
-  ];
-  buildInputs = lib.optional stdenv.cc.isClang openmp;
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}c++" # remove once https://github.com/weizhongli/cdhit/pull/114 is merged
-    "PREFIX=$(out)/bin"
-  ];
-
-  preInstall = "mkdir -p $out/bin";
-
-  postFixup = ''
-    wrapProgram $out/bin/FET.pl --prefix PERL5LIB : $PERL5LIB
-    wrapProgram $out/bin/plot_2d.pl --prefix PERL5LIB : $PERL5LIB
-    wrapProgram $out/bin/clstr_list_sort.pl --prefix PERL5LIB : $PERL5LIB
-  '';
-  meta = {
-    description = "Clustering and comparing protein or nucleotide sequences";
-    homepage = "http://weizhongli-lab.org/cd-hit/";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.bzizou ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/cd/cd-hit/package.nix b/pkgs/by-name/cd/cd-hit/package.nix
new file mode 100644
index 000000000000..11eb2fe7646f
--- /dev/null
+++ b/pkgs/by-name/cd/cd-hit/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  zlib,
+  perl,
+  perlPackages,
+  llvmPackages,
+}:
+
+stdenv.mkDerivation rec {
+  version = "4.8.1";
+  pname = "cd-hit";
+
+  src = fetchFromGitHub {
+    owner = "weizhongli";
+    repo = "cdhit";
+    rev = "V${version}";
+    sha256 = "032nva6iiwmw59gjipm1mv0xlcckhxsf45mc2qbnv19lbis0q22i";
+  };
+
+  propagatedBuildInputs = [
+    perl
+    perlPackages.TextNSP
+    perlPackages.ImageMagick
+  ];
+
+  nativeBuildInputs = [
+    zlib
+    makeWrapper
+  ];
+  buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp;
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}c++" # remove once https://github.com/weizhongli/cdhit/pull/114 is merged
+    "PREFIX=$(out)/bin"
+  ];
+
+  preInstall = "mkdir -p $out/bin";
+
+  postFixup = ''
+    wrapProgram $out/bin/FET.pl --prefix PERL5LIB : $PERL5LIB
+    wrapProgram $out/bin/plot_2d.pl --prefix PERL5LIB : $PERL5LIB
+    wrapProgram $out/bin/clstr_list_sort.pl --prefix PERL5LIB : $PERL5LIB
+  '';
+  meta = {
+    description = "Clustering and comparing protein or nucleotide sequences";
+    homepage = "http://weizhongli-lab.org/cd-hit/";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.bzizou ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9c943df90e8..3dc57d4b74a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12158,10 +12158,6 @@ with pkgs;
 
   ### SCIENCE/BIOLOGY
 
-  cd-hit = callPackage ../applications/science/biology/cd-hit {
-    inherit (llvmPackages) openmp;
-  };
-
   deepdiff = with python3Packages; toPythonApplication deepdiff;
 
   deep-translator = with python3Packages; toPythonApplication deep-translator;
