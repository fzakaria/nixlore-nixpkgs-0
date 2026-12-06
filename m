From: "iopq" <iop_jr@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] udp2raw: fix runtime error
Date: Sun, 06 Dec 2026 01:24:26 +0000
Message-ID: <598159.patch.bdddf642722e@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/bdddf642722e39f4cab224a529c0d2f6bd222d62
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes
https://github.com/NixOS/nixpkgs/issues/359699

this version successfully connects to the server

Assisted-by: ChatGPT (GPT-6)
(cherry picked from commit 1ebca8ecbbcbe87c6b66520108be22049e4f0b41)
---
 pkgs/by-name/ud/udp2raw/package.nix | 40 ++++++++++++++++++-----------
 1 file changed, 25 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ud/udp2raw/package.nix b/pkgs/by-name/ud/udp2raw/package.nix
index 0782f1346414..cce599b761a3 100644
--- a/pkgs/by-name/ud/udp2raw/package.nix
+++ b/pkgs/by-name/ud/udp2raw/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
-  cmake,
+  gnumake,
   makeWrapper,
   iptables,
+  glibc,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,28 +19,38 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mchSaqw6sOJ7+dydCM8juP7QMOVUrPL4MFA79Rvyjdo=";
   };
 
-  patches = [
-    # Add install target to CMakeLists.txt
-    # https://github.com/wangyu-/udp2raw/pull/469
-    (fetchpatch {
-      url = "https://github.com/wangyu-/udp2raw/commit/4559e6d47bb69fda0fbd3fb4b7d04ddb1cf5e2ae.patch";
-      hash = "sha256-2csZdXmMW89tjXhN5QIK0rnMSXlFjLvwGnmieeKRX90=";
-    })
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    iptables
   ];
 
   postPatch = ''
     echo 'const char *gitversion = "${finalAttrs.version}";' > git_version.h
-    # Adress sanitization crashes the application, reported upstream at https://github.com/wangyu-/udp2raw/issues/474
-    substituteInPlace CMakeLists.txt --replace "sanitize=address," "sanitize="
+    substituteInPlace makefile --replace-fail "-static" ""
   '';
 
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
+  dontConfigure = true;
+
+  makeFlags = [
+    "-o"
+    "git_version"
+    "cc_local=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
   ];
 
+  makeTarget = "all";
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 udp2raw "$out/bin/udp2raw"
+    runHook postInstall
+  '';
+
   postInstall = ''
-    wrapProgram "$out/bin/udp2raw" --prefix PATH : "${lib.makeBinPath [ iptables ]}"
+    wrapProgram "$out/bin/udp2raw" \
+      --prefix PATH : "${lib.makeBinPath [ iptables ]}"
   '';
 
   meta = {
