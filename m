From: =?utf-8?q?Galder_Zamarre=C3=B1o?= <galder@ibm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-spawn: 0.3.12 -> 0.4.2
Date: Thu, 05 Nov 2026 05:54:52 +0000
Message-ID: <583480.patch.a72a8ec45ca1@nixpkgs.nixlore.dev>
In-Reply-To: <583480@nixpkgs.nixlore.dev>
References: <583480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583480/commits/a72a8ec45ca1ad7a79c2a8aba2dc9000ec341c62
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Add isx-proxy binary (per-platform, like the main binary)
* Add patchelf 0.15.2 override to work around patchelf 0.19.2 corrupting
  GraalVM native images (NixOS/nixpkgs#577387)
* Add stdenv.cc.cc.lib to buildInputs for isx-proxy's libstdc++ dependency
* update updateScript to also update isx-proxy hashes
---
 pkgs/by-name/in/incus-spawn/package.nix | 45 ++++++++++++++++++++++---
 1 file changed, 40 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/incus-spawn/package.nix b/pkgs/by-name/in/incus-spawn/package.nix
index 5e65c423942b..7e26ccee21ea 100644
--- a/pkgs/by-name/in/incus-spawn/package.nix
+++ b/pkgs/by-name/in/incus-spawn/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   stdenvNoCC,
   fetchurl,
   autoPatchelfHook,
+  patchelf,
   installShellFiles,
   zlib,
   testers,
@@ -14,7 +16,7 @@
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
-  version = "0.3.12";
+  version = "0.4.2";
   pname = "incus-spawn";
 
   src =
@@ -31,9 +33,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     installShellFiles
   ]
-  ++ lib.optional stdenvNoCC.hostPlatform.isLinux autoPatchelfHook;
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    # FIXME: drop patchelf override after patchelf 0.19.3 lands in stdenv.
+    # patchelf 0.19.2 corrupts GraalVM native images by splitting LOAD
+    # segments when expanding the INTERP section.
+    # https://github.com/NixOS/nixpkgs/issues/577387
+    (patchelf.overrideAttrs (
+      finalAttrs: _: {
+        version = "0.15.2";
+        src = fetchurl {
+          url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
+          hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
+        };
+      }
+    ))
+    autoPatchelfHook
+  ];
 
   buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
     zlib
   ];
 
@@ -42,6 +60,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     install -Dm755 $src $out/bin/isx
     install -Dm755 ${finalAttrs.passthru.git-remote-isx} $out/bin/git-remote-isx
+    install -Dm755 ${finalAttrs.passthru.isx-proxy.${stdenvNoCC.hostPlatform.system}} $out/bin/isx-proxy
 
     runHook postInstall
   '';
@@ -66,15 +85,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://github.com/Sanne/incus-spawn/releases/download/v${finalAttrs.version}/incus-spawn-linux-amd64";
-        hash = "sha256-2gJnH6cfQzL1BVDD80yHtWBiJ5p95SjcVshbEF1mIPo=";
+        hash = "sha256-BEpVPnpneIAax/Q2MEuQB6A5Fkta9JWp4wE60a0FKMM=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://github.com/Sanne/incus-spawn/releases/download/v${finalAttrs.version}/incus-spawn-linux-aarch64";
-        hash = "sha256-Iwg71OUhJNdZc7/z1lVa87CMSKzvVisaat7W1Poxl2c=";
+        hash = "sha256-tW1DlF8tcCSy8c0rXXIHXC555ihw64Qayva9RhXlmSQ=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/Sanne/incus-spawn/releases/download/v${finalAttrs.version}/incus-spawn-macos-aarch64";
-        hash = "sha256-sfEY1AQYJKTEFBOX91QTpQtCgCrd/++eXWLZIgtXE/s=";
+        hash = "sha256-QNV4GRjAJzrwFSnXnlgU90wqkFMYcRQyJwRgEN3Oj0I=";
       };
     };
 
@@ -83,6 +102,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       hash = "sha256-I9zmdLzO7VcfLHdgFD2Lvwiq4fkDw885j1JWsL8c+hA=";
     };
 
+    isx-proxy = {
+      "x86_64-linux" = fetchurl {
+        url = "https://github.com/Sanne/incus-spawn/releases/download/v${finalAttrs.version}/isx-proxy-linux-amd64";
+        hash = "sha256-G5BCvPHzKJ7UOKyf7LTaZRYIjroQPa6CqYGRcr+O/i0=";
+      };
+      "aarch64-linux" = fetchurl {
+        url = "https://github.com/Sanne/incus-spawn/releases/download/v${finalAttrs.version}/isx-proxy-linux-aarch64";
+        hash = "sha256-HTl7WR7STFhtvwrxldfGVesgpkbTz1ecM8uqzSJvAVI=";
+      };
+      "aarch64-darwin" = fetchurl {
+        url = "https://github.com/Sanne/incus-spawn/releases/download/v${finalAttrs.version}/isx-proxy-macos-aarch64";
+        hash = "sha256-UQxX3v+89g9Q1d1qwGx35dv+M9jehdIPQCaE0mon2Q8=";
+      };
+    };
+
     tests.version = testers.testVersion {
       package = incus-spawn;
       command = "isx --version";
@@ -105,6 +139,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       update-source-version incus-spawn "$NEW_VERSION" --source-key="git-remote-isx" --ignore-same-hash
       for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
         update-source-version incus-spawn "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+        update-source-version incus-spawn "$NEW_VERSION" --ignore-same-version --source-key="isx-proxy.$platform"
       done
     '';
   };
