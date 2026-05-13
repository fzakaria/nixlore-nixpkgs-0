From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsign: 0.9.6 -> 1.0.4
Date: Wed, 13 May 2026 14:37:38 +0000
Message-ID: <519811.patch.d08398304160@nixpkgs.nixlore.dev>
In-Reply-To: <519811@nixpkgs.nixlore.dev>
References: <519811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519811/commits/d08398304160437b061faf040748f518d68faed4
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsign/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
index 40f58d68e1c6..e7a946ab4da1 100644
--- a/pkgs/by-name/zs/zsign/package.nix
+++ b/pkgs/by-name/zs/zsign/package.nix
@@ -4,9 +4,7 @@
   stdenv,
   openssl,
   pkg-config,
-  minizip,
   nix-update-script,
-  zlib,
   versionCheckHook,
 }:
 let
@@ -14,33 +12,24 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsign";
-  version = "0.9.6";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "zhlynn";
     repo = "zsign";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e4k3W+FkdydqPy3DuhH6MbC+IilLZfqOb7FAbIiv/kM=";
+    hash = "sha256-NuwV8s+rzsXBha/vqnemvUo6Etm70ZVYL/CZKBJ1szA=";
   };
 
-  postPatch = ''
-    substituteInPlace ../../src/common/archive.cpp \
-      --replace-fail "#include <zip.h>" "#include <minizip/zip.h>" \
-      --replace-fail "#include <unzip.h>" "#include <minizip/unzip.h>"
-  '';
-
   sourceRoot = "${finalAttrs.src.name}/build/${platformName}";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    openssl
-    minizip
-    zlib
-  ];
+  buildInputs = [ openssl ];
 
   makeFlags = [
     "BINDIR=bin/"
     "CXX=${stdenv.cc.targetPrefix}c++"
+    "VERSION=${finalAttrs.version}"
   ];
 
   installPhase = ''
