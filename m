From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] go: use stdenvNoCC for bootstrap
Date: Fri, 04 Sep 2026 11:57:22 +0000
Message-ID: <559867.patch.0683ad8c01b6@nixpkgs.nixlore.dev>
In-Reply-To: <559867@nixpkgs.nixlore.dev>
References: <559867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559867/commits/0683ad8c01b660757cfdbe5f863288625b311186
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/binary.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
index 1d52db4c0548..b4cc4b59b36a 100644
--- a/pkgs/development/compilers/go/binary.nix
+++ b/pkgs/development/compilers/go/binary.nix
@@ -1,15 +1,17 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   version,
   hashes,
   bashNonInteractive,
 }:
 let
-  platform = with stdenv.hostPlatform.go; "${GOOS}-${if GOARCH == "arm" then "armv6l" else GOARCH}";
+  platform =
+    with stdenvNoCC.hostPlatform.go;
+    "${GOOS}-${if GOARCH == "arm" then "armv6l" else GOARCH}";
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   name = "go-${version}-${platform}-bootstrap";
 
   src = fetchurl {
@@ -22,7 +24,7 @@ stdenv.mkDerivation {
   ];
 
   # We must preserve the signature on Darwin
-  dontStrip = stdenv.hostPlatform.isDarwin;
+  dontStrip = stdenvNoCC.hostPlatform.isDarwin;
 
   strictDeps = true;
 
