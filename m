From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cracklib: 2.10.0 -> 2.10.3
Date: Thu, 31 Jul 2025 09:43:53 +0000
Message-ID: <429797.patch.c1c148864b18@nixpkgs.nixlore.dev>
In-Reply-To: <429797@nixpkgs.nixlore.dev>
References: <429797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429797/commits/c1c148864b181d31eb0fde10e6e1ba3370911847
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use fetchFromGitHub to make the updateScript easier and avoid xz style
supply chain issues.

Separate into multiple outputs. The "out" output now doesn't have a bash
dependency anymore because all the scripts are in "bin".

Do not build the massive wordlist anymore. Instead rely on the built-in
one. This is also what e.g. archlinux does and it leads to a massively
smaller package: 10MiB -> 1MiB. This is especially dramatic/relevant
because cracklib is in the mandatory NixOS system closure because it's a
dependency of systemd. This change saves 9MiB transferred to literally
every NixOS machine.
---
 pkgs/by-name/cr/cracklib/package.nix | 104 +++++++++++++++------------
 1 file changed, 58 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/cr/cracklib/package.nix b/pkgs/by-name/cr/cracklib/package.nix
index 76bdad640f0b..886428ae7652 100644
--- a/pkgs/by-name/cr/cracklib/package.nix
+++ b/pkgs/by-name/cr/cracklib/package.nix
@@ -1,70 +1,82 @@
-let
-  version = "2.10.0";
-in
 {
   stdenv,
   lib,
-  buildPackages,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   zlib,
-  gettext,
-  fetchpatch2,
-  lists ? [
-    (fetchurl {
-      url = "https://github.com/cracklib/cracklib/releases/download/v${version}/cracklib-words-${version}.gz";
-      hash = "sha256-JDLo/bSLIijC2DUl+8Q704i2zgw5cxL6t68wvuivPpY=";
-    })
-  ],
+  bash,
+  buildPackages,
+  nix-update-script,
+  pkgsCross,
+  pkgsStatic,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cracklib";
-  inherit version;
+  version = "2.10.3";
 
-  src = fetchurl {
-    url = "https://github.com/${pname}/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-cAw5YMplCx6vAhfWmskZuBHyB1o4dGd7hMceOG3V51Y=";
+  src = fetchFromGitHub {
+    owner = "cracklib";
+    repo = "cracklib";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ORpJje4TGw1STtvRiNEwUwSDbLXdS+WgXGlc1Wtf/gw=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Fixes build failure on Darwin due to missing byte order functions.
-    # https://github.com/cracklib/cracklib/pull/96
-    (fetchpatch2 {
-      url = "https://github.com/cracklib/cracklib/commit/dff319e543272c1fb958261cf9ee8bb82960bc40.patch";
-      hash = "sha256-QaWpEVV6l1kl4OIkJAqkXPVThbo040Rv9X2dY/+syqs=";
-      stripLen = 1;
-    })
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+    "man"
   ];
 
-  nativeBuildInputs = lib.optional (
-    stdenv.hostPlatform != stdenv.buildPlatform
-  ) buildPackages.cracklib;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ buildPackages.cracklib ];
+
   buildInputs = [
     zlib
-    gettext
+    bash
   ];
 
-  postPatch =
-    lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
-      chmod +x util/cracklib-format
-      patchShebangs util
+  configureFlags = [
+    "--without-python"
+  ];
 
+  postInstall =
+    # For cross compilation use the tools from nativeBuildInputs. Otherwise use
+    # the ones in the util directory of the source tree.
+    lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+      PATH=$PATH:util
     ''
     + ''
-      ln -vs ${toString lists} dicts/
+      cracklib-format $out/share/cracklib/cracklib-small \
+      | cracklib-packer $out/share/cracklib/pw_dict
     '';
 
-  postInstall = ''
-    make dict-local
-  '';
-  doInstallCheck = true;
-  installCheckTarget = "test";
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      cross =
+        let
+          systemString = if stdenv.buildPlatform.isAarch64 then "gnu64" else "aarch64-multiplatform";
+        in
+        pkgsCross.${systemString}.cracklib;
+      static = pkgsStatic.cracklib;
+    };
+  };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/cracklib/cracklib";
-    description = "Library for checking the strength of passwords";
-    license = licenses.lgpl21; # Different license for the wordlist: http://www.openwall.com/wordlists
-    maintainers = with maintainers; [ lovek323 ];
-    platforms = platforms.unix;
+    description = "Password checking library";
+    changelog = "https://github.com/cracklib/cracklib/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ lovek323 ];
+    platforms = lib.platforms.unix;
   };
-}
+})
