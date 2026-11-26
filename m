From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macaulay2: 1.26.06 -> 1.26.11
Date: Thu, 26 Nov 2026 15:21:55 +0000
Message-ID: <593684.patch.9930b9c674c4@nixpkgs.nixlore.dev>
In-Reply-To: <593684@nixpkgs.nixlore.dev>
References: <593684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593684/commits/9930b9c674c4380e57aa5b052cda823ecb5a3e0c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9fa18b64de10657865aaa45e9b70f0eda68e0fc)
---
 pkgs/by-name/ma/macaulay2/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index 7b31a1e2c917..99e78c3ac8b7 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -45,6 +45,7 @@
   ntl,
   onetbb,
   openssl,
+  palp,
   R,
   rPackages,
   rWrapper,
@@ -56,6 +57,7 @@
   runtimeShell,
   topcom,
   which,
+  writableTmpDirAsHomeHook,
   xz,
   llvmPackages,
 
@@ -65,16 +67,20 @@
 assert disableDocs -> !downloadDocs;
 let
   generateDocs = !(disableDocs || downloadDocs);
+
+  palpCustom = palp.override {
+    allDimensions = true;
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "macaulay2";
-  version = "1.26.06";
+  version = "1.26.11";
 
   src = fetchFromGitHub {
     owner = "Macaulay2";
     repo = "M2";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-kYxqbMKW+7r6nI4i3o7vvJVf0TGRVLaDviZTFx3PTBI=";
+    hash = "sha256-w8heIm/zgpXQXDqvXJM2jvusUMu+ovLwccPlnBmkDn0=";
   };
 
   buildInputs = [
@@ -140,7 +146,12 @@ stdenv.mkDerivation (finalAttrs: {
     msolve
     nauty
     normaliz
+    palpCustom
     topcom
+  ]
+  ++ lib.optionals generateDocs [
+    # some documentation generation tries to save stuff in $HOME
+    writableTmpDirAsHomeHook
   ];
 
   __structuredAttrs = true;
@@ -184,7 +195,7 @@ stdenv.mkDerivation (finalAttrs: {
     let
       docs = fetchurl {
         url = "https://macaulay2.com/Downloads/OtherSourceCode/Macaulay2-docs-${finalAttrs.version}.tar.gz";
-        hash = "sha256-0+ilvDh87Gmwzx0bLhT6nnadcPwgU3uB6pKhP9VqW0Q=";
+        hash = "sha256-lLxoNkM4DC8JuVf3EYAVcPVkA9eB7hjvqTYMDlL4104=";
       };
     in
     if downloadDocs then
@@ -225,6 +236,7 @@ stdenv.mkDerivation (finalAttrs: {
           nauty
           normaliz
           openssl
+          palpCustom
           R
           topcom
         ]
