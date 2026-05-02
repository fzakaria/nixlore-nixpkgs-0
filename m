From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iscc: fix link issue
Date: Sat, 02 May 2026 08:36:19 +0000
Message-ID: <515784.patch.68ec4fb67e90@nixpkgs.nixlore.dev>
In-Reply-To: <515784@nixpkgs.nixlore.dev>
References: <515784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515784/commits/68ec4fb67e902cb5f2f1c351878dbec8c54f2993
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/iscc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
index 8c9197038f02..66b4695118de 100644
--- a/pkgs/by-name/is/iscc/package.nix
+++ b/pkgs/by-name/is/iscc/package.nix
@@ -9,13 +9,13 @@
 
 let
   version = "6.4.1";
-  majorVersion = builtins.substring 0 1 version;
+  tagVersion = lib.replaceStrings [ "." ] [ "_" ] version;
 in
 stdenvNoCC.mkDerivation rec {
   pname = "iscc";
   inherit version;
   src = fetchurl {
-    url = "https://files.jrsoftware.org/is/${majorVersion}/innosetup-${version}.exe";
+    url = "https://github.com/jrsoftware/issrc/releases/download/is-${tagVersion}/innosetup-${version}.exe";
     hash = "sha256-9Bdg4fGuFdIIm7arFi4hcguSrnUG7XBmezkgAGPWjjQ=";
   };
   nativeBuildInputs = [
@@ -24,12 +24,15 @@ stdenvNoCC.mkDerivation rec {
   ];
   unpackPhase = ''
     runHook preUnpack
+
     innoextract $src
+
     runHook postUnpack
   '';
   dontBuild = true;
   installPhase = ''
     runHook preInstall
+
     mkdir -p "$out/bin"
     cp -r ./app/* "$out/bin"
 
