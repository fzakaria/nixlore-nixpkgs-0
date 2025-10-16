From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tocaia: init at 0.9.0
Date: Thu, 16 Oct 2025 05:41:12 +0000
Message-ID: <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
In-Reply-To: <452481@nixpkgs.nixlore.dev>
References: <452481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452481/commits/530f37a642d28a0d82d7e4ec1dbc24a8fe7b7f5d
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tocaia/package.nix | 29 ++++++++++++-----------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/to/tocaia/package.nix b/pkgs/by-name/to/tocaia/package.nix
index fbb881168738..23ab2dd13fc9 100644
--- a/pkgs/by-name/to/tocaia/package.nix
+++ b/pkgs/by-name/to/tocaia/package.nix
@@ -1,32 +1,27 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tocaia";
   version = "0.9.0";
 
-  src = fetchgit {
-    url = "https://github.com/manipuladordedados/tocaia.git";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-Np+Awn5KGoAbeoUEkcAeVwnNCqI2Iy+19Zj1RkNfgXU=";
+  src = fetchFromGitHub {
+    owner = "manipuladordedados";
+    repo = "tocaia";
+    tag = finalAttrs.version;
+    hash = "sha256-Np+Awn5KGoAbeoUEkcAeVwnNCqI2Iy+19Zj1RkNfgXU=";
   };
 
-  buildPhase = ''
-    make
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -a tocaia $out/bin
-  '';
-
+  meta = {
   meta = with lib; {
-    description = "Portable TUI Gopher client written in C89 for POSIX systems";
     homepage = "https://github.com/manipuladordedados/tocaia";
-    license = licenses.bsd2;
+    changelog = "https://github.com/manipuladordedados/tocaia/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ manipuladordedados ];
+    platforms = lib.platforms.unix;
     maintainers = with maintainers; [ manipuladordedados ];
     platforms = platforms.unix;
   };
