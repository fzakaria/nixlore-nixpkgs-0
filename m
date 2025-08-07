From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] peazip: refactored to use finalAttrs syntax
Date: Thu, 07 Aug 2025 12:05:36 +0000
Message-ID: <431728.patch.5d86a990312b@nixpkgs.nixlore.dev>
In-Reply-To: <431728@nixpkgs.nixlore.dev>
References: <431728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431728/commits/5d86a990312b977dfc9ab2a950b26a995d08d952
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peazip/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index 02ae4276f8ad..186b9b245453 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -15,17 +15,24 @@
   writableTmpDirAsHomeHook,
 }:
 
-stdenv.mkDerivation rec {
+let
+  # peazip looks for the "7z", not "7zz"
+  _7z = runCommand "7z" { } ''
+    mkdir -p $out/bin
+    ln -s ${_7zz}/bin/7zz $out/bin/7z
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "peazip";
   version = "10.6.0";
 
   src = fetchFromGitHub {
     owner = "peazip";
     repo = "peazip";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-oRgsT2j5P6jbaBAgLMGArJ+pCVSgC/CJcHM45mRw6Bs=";
   };
-  sourceRoot = "${src.name}/peazip-sources";
+  sourceRoot = "${finalAttrs.src.name}/peazip-sources";
 
   postPatch = ''
     # set it to use compression programs from $PATH
@@ -48,7 +55,7 @@ stdenv.mkDerivation rec {
     libqtpas
   ]);
 
-  NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath buildInputs}";
+  env.NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath finalAttrs.buildInputs}";
 
   buildPhase = ''
     pushd dev
@@ -58,12 +65,6 @@ stdenv.mkDerivation rec {
     popd
   '';
 
-  # peazip looks for the "7z", not "7zz"
-  _7z = runCommand "7z" { } ''
-    mkdir -p $out/bin
-    ln -s ${_7zz}/bin/7zz $out/bin/7z
-  '';
-
   installPhase = ''
     runHook preInstall
 
@@ -122,4 +123,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ annaaurora ];
     mainProgram = "peazip";
   };
-}
+})
