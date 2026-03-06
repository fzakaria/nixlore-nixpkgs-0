From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercury: move to by-name
Date: Fri, 06 Mar 2026 09:50:29 +0000
Message-ID: <497152.patch.2a99b372505a@nixpkgs.nixlore.dev>
In-Reply-To: <497152@nixpkgs.nixlore.dev>
References: <497152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497152/commits/2a99b372505a8b34dbbf0796a5de2fa0956aac17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b021b23f9642283d900375b1b8f836f5c9764629)
---
 pkgs/by-name/me/mercury/package.nix           | 82 +++++++++++++++++++
 .../development/compilers/mercury/default.nix | 82 -------------------
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 82 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/me/mercury/package.nix
 delete mode 100644 pkgs/development/compilers/mercury/default.nix

diff --git a/pkgs/by-name/me/mercury/package.nix b/pkgs/by-name/me/mercury/package.nix
new file mode 100644
index 000000000000..10a1d8b570c0
--- /dev/null
+++ b/pkgs/by-name/me/mercury/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gcc,
+  flex,
+  bison,
+  texinfo,
+  openjdk8_headless,
+  erlang,
+  makeWrapper,
+  readline,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mercury";
+  version = "22.01.8";
+
+  src = fetchurl {
+    url = "https://dl.mercurylang.org/release/mercury-srcdist-${version}.tar.gz";
+    sha256 = "sha256-oJfozI7KAVLtlSfByvc+XJyD9q2h0xOiW4D+eQcvutg=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    gcc
+    flex
+    bison
+    texinfo
+    openjdk8_headless
+    erlang
+    readline
+  ];
+
+  patchPhase = ''
+    # Fix calls to programs in /bin
+    for p in uname pwd ; do
+      for f in $(egrep -lr /bin/$p *) ; do
+        sed -i 's@/bin/'$p'@'$p'@g' $f ;
+      done
+    done
+  '';
+
+  preConfigure = ''
+    mkdir -p $out/lib/mercury/cgi-bin ;
+    configureFlags="--enable-deep-profiler=$out/lib/mercury/cgi-bin";
+  '';
+
+  preBuild = ''
+    # Mercury buildsystem does not take -jN directly.
+    makeFlags="PARALLEL=-j$NIX_BUILD_CORES" ;
+  '';
+
+  postInstall = ''
+    # Wrap with compilers for the different targets.
+    for e in $(ls $out/bin) ; do
+      wrapProgram $out/bin/$e \
+        --prefix PATH ":" "${gcc}/bin" \
+        --prefix PATH ":" "${openjdk8_headless}/bin" \
+        --prefix PATH ":" "${erlang}/bin"
+    done
+  '';
+
+  meta = {
+    description = "Pure logic programming language";
+    longDescription = ''
+      Mercury is a logic/functional programming language which combines the
+      clarity and expressiveness of declarative programming with advanced
+      static analysis and error detection features.  Its highly optimized
+      execution algorithm delivers efficiency far in excess of existing logic
+      programming systems, and close to conventional programming systems.
+      Mercury addresses the problems of large-scale program development,
+      allowing modularity, separate compilation, and numerous optimization/time
+      trade-offs.
+    '';
+    homepage = "https://mercurylang.org/";
+    changelog = "https://dl.mercurylang.org/release/release-notes-${version}.html";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ vieta ];
+  };
+}
diff --git a/pkgs/development/compilers/mercury/default.nix b/pkgs/development/compilers/mercury/default.nix
deleted file mode 100644
index 9e8cd70bc075..000000000000
--- a/pkgs/development/compilers/mercury/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gcc,
-  flex,
-  bison,
-  texinfo,
-  jdk_headless,
-  erlang,
-  makeWrapper,
-  readline,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mercury";
-  version = "22.01.8";
-
-  src = fetchurl {
-    url = "https://dl.mercurylang.org/release/mercury-srcdist-${version}.tar.gz";
-    sha256 = "sha256-oJfozI7KAVLtlSfByvc+XJyD9q2h0xOiW4D+eQcvutg=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    gcc
-    flex
-    bison
-    texinfo
-    jdk_headless
-    erlang
-    readline
-  ];
-
-  patchPhase = ''
-    # Fix calls to programs in /bin
-    for p in uname pwd ; do
-      for f in $(egrep -lr /bin/$p *) ; do
-        sed -i 's@/bin/'$p'@'$p'@g' $f ;
-      done
-    done
-  '';
-
-  preConfigure = ''
-    mkdir -p $out/lib/mercury/cgi-bin ;
-    configureFlags="--enable-deep-profiler=$out/lib/mercury/cgi-bin";
-  '';
-
-  preBuild = ''
-    # Mercury buildsystem does not take -jN directly.
-    makeFlags="PARALLEL=-j$NIX_BUILD_CORES" ;
-  '';
-
-  postInstall = ''
-    # Wrap with compilers for the different targets.
-    for e in $(ls $out/bin) ; do
-      wrapProgram $out/bin/$e \
-        --prefix PATH ":" "${gcc}/bin" \
-        --prefix PATH ":" "${jdk_headless}/bin" \
-        --prefix PATH ":" "${erlang}/bin"
-    done
-  '';
-
-  meta = {
-    description = "Pure logic programming language";
-    longDescription = ''
-      Mercury is a logic/functional programming language which combines the
-      clarity and expressiveness of declarative programming with advanced
-      static analysis and error detection features.  Its highly optimized
-      execution algorithm delivers efficiency far in excess of existing logic
-      programming systems, and close to conventional programming systems.
-      Mercury addresses the problems of large-scale program development,
-      allowing modularity, separate compilation, and numerous optimization/time
-      trade-offs.
-    '';
-    homepage = "https://mercurylang.org/";
-    changelog = "https://dl.mercurylang.org/release/release-notes-${version}.html";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ vieta ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1f817781fef..4a0850b145e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5135,10 +5135,6 @@ with pkgs;
     mkLLVMPackages
     ;
 
-  mercury = callPackage ../development/compilers/mercury {
-    jdk_headless = openjdk8_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
-
   mitschemeX11 = mitscheme.override {
     enableX11 = true;
   };
