From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reaper-{sws,reapack}-extension: attempt darwin source build
Date: Wed, 27 May 2026 19:22:09 +0000
Message-ID: <524972.patch.ea468942a1ca@nixpkgs.nixlore.dev>
In-Reply-To: <524972@nixpkgs.nixlore.dev>
References: <524972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524972/commits/ea468942a1ca8fd4510ba5b4a9f7ec558e22c8d5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../re/reaper-reapack-extension/darwin.nix    | 36 ------------
 .../re/reaper-reapack-extension/linux.nix     | 57 -------------------
 .../re/reaper-reapack-extension/package.nix   | 54 +++++++++++++++---
 .../re/reaper-sws-extension/darwin.nix        | 54 ------------------
 .../by-name/re/reaper-sws-extension/linux.nix | 39 -------------
 .../re/reaper-sws-extension/package.nix       | 39 ++++++++++---
 6 files changed, 78 insertions(+), 201 deletions(-)
 delete mode 100644 pkgs/by-name/re/reaper-reapack-extension/darwin.nix
 delete mode 100644 pkgs/by-name/re/reaper-reapack-extension/linux.nix
 delete mode 100644 pkgs/by-name/re/reaper-sws-extension/darwin.nix
 delete mode 100644 pkgs/by-name/re/reaper-sws-extension/linux.nix

diff --git a/pkgs/by-name/re/reaper-reapack-extension/darwin.nix b/pkgs/by-name/re/reaper-reapack-extension/darwin.nix
deleted file mode 100644
index d44bf2c324bb..000000000000
--- a/pkgs/by-name/re/reaper-reapack-extension/darwin.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenvNoCC,
-  fetchurl,
-  pname,
-  version,
-  meta,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  inherit
-    pname
-    version
-    meta
-    ;
-  src = fetchurl {
-    url =
-      let
-        arch = if stdenvNoCC.hostPlatform.system == "x86_64-darwin" then "x86_64" else "arm64";
-      in
-      "https://github.com/cfillion/reapack/releases/download/v${finalAttrs.version}/reaper_reapack-${arch}.dylib";
-    hash =
-      {
-        x86_64-darwin = "sha256-slLzjIWpEzOn4GAcRwb6WdJSVExuQK0cVgHgd7qM4oE=";
-        aarch64-darwin = "sha256-eFKEUuTUWE4Wp/vWVrvTbK78U6TicvRXSWggVAH2Og4=";
-      }
-      .${stdenvNoCC.hostPlatform.system};
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -D * -t $out/UserPlugins
-    runHook postInstall
-  '';
-})
diff --git a/pkgs/by-name/re/reaper-reapack-extension/linux.nix b/pkgs/by-name/re/reaper-reapack-extension/linux.nix
deleted file mode 100644
index 04fd22b25267..000000000000
--- a/pkgs/by-name/re/reaper-reapack-extension/linux.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  boost,
-  catch2_3,
-  cmake,
-  curl,
-  fetchFromGitHub,
-  git,
-  libxml2,
-  openssl,
-  php,
-  ruby,
-  sqlite,
-  stdenv,
-  zlib,
-
-  pname,
-  version,
-  meta,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  inherit
-    pname
-    version
-    meta
-    ;
-
-  src = fetchFromGitHub {
-    owner = "cfillion";
-    repo = "reapack";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-RhXAjTNAJegeCJaYkvwJedZrXRA92dQ0EeHJr9ngeCg=";
-    fetchSubmodules = true;
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    git
-    php
-    ruby
-  ];
-
-  buildInputs = [
-    boost
-    catch2_3
-    curl
-    libxml2
-    openssl
-    sqlite
-    zlib
-  ];
-
-  cmakeFlags = [ "-Wno-dev" ];
-
-})
diff --git a/pkgs/by-name/re/reaper-reapack-extension/package.nix b/pkgs/by-name/re/reaper-reapack-extension/package.nix
index 1f5bafa0574c..49c17b3d2f0b 100644
--- a/pkgs/by-name/re/reaper-reapack-extension/package.nix
+++ b/pkgs/by-name/re/reaper-reapack-extension/package.nix
@@ -1,14 +1,53 @@
 {
   lib,
-  stdenvNoCC,
-  callPackage,
+  boost,
+  catch2_3,
+  cmake,
+  curl,
+  fetchFromGitHub,
+  git,
+  libxml2,
+  openssl,
+  php,
+  ruby,
+  sqlite,
+  stdenv,
+  zlib,
 }:
-let
-  p = if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix;
-in
-callPackage p {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "reaper-reapack-extension";
   version = "1.2.5";
+
+  src = fetchFromGitHub {
+    owner = "cfillion";
+    repo = "reapack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RhXAjTNAJegeCJaYkvwJedZrXRA92dQ0EeHJr9ngeCg=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    git
+    php
+    ruby
+  ];
+
+  buildInputs = [
+    boost
+    catch2_3
+    curl
+    libxml2
+    openssl
+    sqlite
+    zlib
+  ];
+
+  cmakeFlags = [ "-Wno-dev" ];
+
   meta = {
     description = "Package manager for REAPER";
     homepage = "https://reapack.com/";
@@ -24,4 +63,5 @@ callPackage p {
       "aarch64-darwin"
     ];
   };
-}
+
+})
diff --git a/pkgs/by-name/re/reaper-sws-extension/darwin.nix b/pkgs/by-name/re/reaper-sws-extension/darwin.nix
deleted file mode 100644
index 3011ad5e7ee6..000000000000
--- a/pkgs/by-name/re/reaper-sws-extension/darwin.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  stdenvNoCC,
-  fetchurl,
-  pname,
-  version,
-  meta,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  inherit
-    pname
-    version
-    meta
-    ;
-  srcs =
-
-    let
-      plugin = fetchurl {
-        url =
-          let
-            arch = if stdenvNoCC.hostPlatform.system == "x86_64-darwin" then "x86_64" else "arm64";
-          in
-          "https://github.com/reaper-oss/sws/releases/download/v${finalAttrs.version}/reaper_sws-${arch}.dylib";
-        hash =
-          {
-            x86_64-darwin = "sha256-c0enRIXFN+dMDdxTQ3hFv0almTF0dfrSHILNigJp2Js=";
-            aarch64-darwin = "sha256-jmuob0qslYhxiE2ShfTwY4RJAKBLJSUb+VBEM0sQPbo=";
-          }
-          .${stdenvNoCC.hostPlatform.system};
-      };
-    in
-    [
-      plugin
-      (fetchurl {
-        url = "https://github.com/reaper-oss/sws/releases/download/v${finalAttrs.version}/sws_python64.py";
-        hash = "sha256-GDlvfARg1g5oTH2itEug6Auxr9iFlPDdGueInGmHqSI=";
-      })
-      (fetchurl {
-        url = "https://github.com/reaper-oss/sws/releases/download/v${finalAttrs.version}/sws_python32.py";
-        hash = "sha256-np2r568csSdIS7VZHDASroZlXhpfxXwNn0gROTinWU4=";
-      })
-    ];
-
-  unpackCmd = ''
-    cp $curSrc $(stripHash $curSrc)
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -D -t $out/Scripts *.py
-    install -D -t $out/UserPlugins *.dylib
-    runHook postInstall
-  '';
-})
diff --git a/pkgs/by-name/re/reaper-sws-extension/linux.nix b/pkgs/by-name/re/reaper-sws-extension/linux.nix
deleted file mode 100644
index 892c40506ee6..000000000000
--- a/pkgs/by-name/re/reaper-sws-extension/linux.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  php,
-  perl,
-  git,
-  pkg-config,
-  gtk3,
-
-  pname,
-  version,
-  meta,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version meta;
-
-  src = fetchFromGitHub {
-    owner = "reaper-oss";
-    repo = "sws";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-J2igVacDClHgKGZ2WATcd5XW2FkarKtALxVLgqa90Cs=";
-    fetchSubmodules = true;
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    git
-    perl
-    php
-    pkg-config
-  ];
-
-  buildInputs = [ gtk3 ];
-
-})
diff --git a/pkgs/by-name/re/reaper-sws-extension/package.nix b/pkgs/by-name/re/reaper-sws-extension/package.nix
index f4f2a33aadee..4cbaac605af1 100644
--- a/pkgs/by-name/re/reaper-sws-extension/package.nix
+++ b/pkgs/by-name/re/reaper-sws-extension/package.nix
@@ -1,15 +1,38 @@
 {
   lib,
-  stdenvNoCC,
-  callPackage,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  php,
+  perl,
+  git,
+  pkg-config,
+  gtk3,
 }:
-let
-  p = if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix;
-in
-callPackage p {
-
+stdenv.mkDerivation (finalAttrs: {
   pname = "reaper-sws-extension";
   version = "2.14.0.7";
+
+  src = fetchFromGitHub {
+    owner = "reaper-oss";
+    repo = "sws";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J2igVacDClHgKGZ2WATcd5XW2FkarKtALxVLgqa90Cs=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    git
+    perl
+    php
+    pkg-config
+  ];
+
+  buildInputs = [ gtk3 ];
+
   meta = {
     description = "Reaper Plugin Extension";
     longDescription = ''
@@ -26,4 +49,4 @@ callPackage p {
       "aarch64-darwin"
     ];
   };
-}
+})
