From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nebula-de-esser: 3.2.0 -> 3.3.0
Date: Thu, 18 Jun 2026 02:50:18 +0000
Message-ID: <532857.patch.046aab8ec521@nixpkgs.nixlore.dev>
In-Reply-To: <532857@nixpkgs.nixlore.dev>
References: <532857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532857/commits/046aab8ec521512a12031095bae5621f87c8e16b
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nebula-de-esser/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ne/nebula-de-esser/package.nix b/pkgs/by-name/ne/nebula-de-esser/package.nix
index 80db86f1e337..d9ea155b74eb 100644
--- a/pkgs/by-name/ne/nebula-de-esser/package.nix
+++ b/pkgs/by-name/ne/nebula-de-esser/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nebula-de-esser";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "subhankardas15071992-cloud";
     repo = "Nebula-De-Esser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N+tVlhGTBRXZDKGRYo2WUamiekTe1FXvpqm34lwu2Z8=";
+    hash = "sha256-vV7Qc5WxGvb6h3o1CXTLYZzpWSc3ASt8cq3opI3qjEg=";
   };
 
-  cargoHash = "sha256-+z6oFjmPr2bLf81F4Q3dJC+x+RWeZnnnMHrWLphTsq0=";
+  cargoHash = "sha256-swhj9JQsDCFYzB/+qKffcdcIOAZ1HXmrgZ/Iy/rxG1M=";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -65,16 +65,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    clapDir="${
-      if stdenv.hostPlatform.isDarwin then "$out/Library/Audio/Plug-Ins/CLAP" else "$out/lib/clap"
-    }"
     vst3Dir="${
       if stdenv.hostPlatform.isDarwin then "$out/Library/Audio/Plug-Ins/VST3" else "$out/lib/vst3"
     }"
 
-    mkdir -p "$clapDir" "$vst3Dir"
+    mkdir -p "$vst3Dir"
 
-    cp -r "target/bundled/Nebula De-Esser.clap" "$clapDir/"
     cp -r "target/bundled/Nebula De-Esser.vst3" "$vst3Dir/"
 
     runHook postInstall
