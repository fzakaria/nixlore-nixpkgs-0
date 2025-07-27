From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] koka: migrate to pkgs/by-name
Date: Sun, 27 Jul 2025 07:06:14 +0000
Message-ID: <428791.patch.e0bac290b98c@nixpkgs.nixlore.dev>
In-Reply-To: <428791@nixpkgs.nixlore.dev>
References: <428791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428791/commits/e0bac290b98c92037c6fb7737557cf45be72325a
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koka/package.nix            | 110 ++++++++++++++++++
 pkgs/development/compilers/koka/default.nix | 117 --------------------
 pkgs/top-level/all-packages.nix             |   4 -
 3 files changed, 110 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/by-name/ko/koka/package.nix
 delete mode 100644 pkgs/development/compilers/koka/default.nix

diff --git a/pkgs/by-name/ko/koka/package.nix b/pkgs/by-name/ko/koka/package.nix
new file mode 100644
index 000000000000..c761f3ca3126
--- /dev/null
+++ b/pkgs/by-name/ko/koka/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkgsHostTarget,
+  haskellPackages,
+  cmake,
+  makeWrapper,
+}:
+
+let
+  version = "3.2.2";
+
+  src = fetchFromGitHub {
+    owner = "koka-lang";
+    repo = "koka";
+    rev = "v${version}";
+    hash = "sha256-k1N085NoAlxewAhg5UDMo7IUf2A6gCTc9k5MWMbU0d0=";
+    fetchSubmodules = true;
+  };
+
+  kklib = stdenv.mkDerivation {
+    pname = "kklib";
+    inherit version;
+    src = "${src}/kklib";
+    nativeBuildInputs = [ cmake ];
+    outputs = [
+      "out"
+      "dev"
+    ];
+    postInstall = ''
+      mkdir -p ''${!outputDev}/share/koka/v${version}
+      cp -a ../../kklib ''${!outputDev}/share/koka/v${version}
+    '';
+  };
+
+  inherit (pkgsHostTarget.targetPackages.stdenv) cc;
+  runtimeDeps = [
+    cc
+    cc.bintools.bintools
+    pkgsHostTarget.gnumake
+    pkgsHostTarget.cmake
+  ];
+in
+haskellPackages.mkDerivation {
+  pname = "koka";
+  inherit version src;
+
+  isLibrary = false;
+  isExecutable = true;
+
+  buildTools = [ makeWrapper ];
+
+  libraryToolDepends = with haskellPackages; [
+    hpack
+  ];
+
+  executableHaskellDepends = with haskellPackages; [
+    aeson
+    array
+    async
+    base
+    bytestring
+    co-log-core
+    cond
+    containers
+    directory
+    FloatingHex
+    isocline
+    lens
+    lsp
+    mtl
+    network
+    network-simple
+    parsec
+    process
+    text
+    text-rope
+    time
+    kklib
+  ];
+
+  executableToolDepends = with haskellPackages; [
+    alex
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/koka/v${version}
+    cp -a lib $out/share/koka/v${version}
+    ln -s ${kklib.dev}/share/koka/v${version}/kklib $out/share/koka/v${version}
+    wrapProgram "$out/bin/koka" \
+      --set CC "${lib.getBin cc}/bin/${cc.targetPrefix}cc" \
+      --prefix PATH : "${lib.makeSearchPath "bin" runtimeDeps}"
+  '';
+
+  doHaddock = false;
+
+  doCheck = false;
+
+  prePatch = "hpack";
+
+  description = "Koka language compiler and interpreter";
+  homepage = "https://github.com/koka-lang/koka";
+  changelog = "https://github.com/koka-lang/koka/blob/v${version}/doc/spec/news.mdk";
+  license = lib.licenses.asl20;
+  maintainers = with lib.maintainers; [
+    siraben
+    sternenseemann
+  ];
+}
diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
deleted file mode 100644
index b64b7f03bb60..000000000000
--- a/pkgs/development/compilers/koka/default.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  stdenv,
-  pkgsHostTarget,
-  cmake,
-  makeWrapper,
-  mkDerivation,
-  fetchFromGitHub,
-  alex,
-  lib,
-  hpack,
-  aeson,
-  array,
-  async,
-  base,
-  bytestring,
-  co-log-core,
-  cond,
-  containers,
-  directory,
-  FloatingHex,
-  isocline,
-  lens,
-  lsp,
-  mtl,
-  network,
-  network-simple,
-  parsec,
-  process,
-  text,
-  text-rope,
-  time,
-}:
-
-let
-  version = "3.2.2";
-  src = fetchFromGitHub {
-    owner = "koka-lang";
-    repo = "koka";
-    rev = "v${version}";
-    hash = "sha256-k1N085NoAlxewAhg5UDMo7IUf2A6gCTc9k5MWMbU0d0=";
-    fetchSubmodules = true;
-  };
-  kklib = stdenv.mkDerivation {
-    pname = "kklib";
-    inherit version;
-    src = "${src}/kklib";
-    nativeBuildInputs = [ cmake ];
-    outputs = [
-      "out"
-      "dev"
-    ];
-    postInstall = ''
-      mkdir -p ''${!outputDev}/share/koka/v${version}
-      cp -a ../../kklib ''${!outputDev}/share/koka/v${version}
-    '';
-  };
-  inherit (pkgsHostTarget.targetPackages.stdenv) cc;
-  runtimeDeps = [
-    cc
-    cc.bintools.bintools
-    pkgsHostTarget.gnumake
-    pkgsHostTarget.cmake
-  ];
-in
-mkDerivation rec {
-  pname = "koka";
-  inherit version src;
-  isLibrary = false;
-  isExecutable = true;
-  libraryToolDepends = [ hpack ];
-  executableHaskellDepends = [
-    aeson
-    array
-    async
-    base
-    bytestring
-    co-log-core
-    cond
-    containers
-    directory
-    FloatingHex
-    isocline
-    lens
-    lsp
-    mtl
-    network
-    network-simple
-    parsec
-    process
-    text
-    text-rope
-    time
-    kklib
-  ];
-  executableToolDepends = [
-    alex
-    makeWrapper
-  ];
-  postInstall = ''
-    mkdir -p $out/share/koka/v${version}
-    cp -a lib $out/share/koka/v${version}
-    ln -s ${kklib.dev}/share/koka/v${version}/kklib $out/share/koka/v${version}
-    wrapProgram "$out/bin/koka" \
-      --set CC "${lib.getBin cc}/bin/${cc.targetPrefix}cc" \
-      --prefix PATH : "${lib.makeSearchPath "bin" runtimeDeps}"
-  '';
-  doCheck = false;
-  prePatch = "hpack";
-  description = "Koka language compiler and interpreter";
-  homepage = "https://github.com/koka-lang/koka";
-  changelog = "${homepage}/blob/master/doc/spec/news.mdk";
-  license = lib.licenses.asl20;
-  maintainers = with lib.maintainers; [
-    siraben
-    sternenseemann
-  ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index affa0ae81764..75dae499eeef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5713,10 +5713,6 @@ with pkgs;
   julia-stable-bin = julia_111-bin;
   julia-bin = julia-stable-bin;
 
-  koka = haskell.lib.compose.justStaticExecutables (
-    haskellPackages.callPackage ../development/compilers/koka { }
-  );
-
   kotlin = callPackage ../development/compilers/kotlin { };
   kotlin-native = callPackage ../development/compilers/kotlin/native.nix { };
 
