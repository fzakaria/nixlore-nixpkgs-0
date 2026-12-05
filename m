From: "Hugo Martel" <hugo.martel@ens-lyon.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ns-3: 47 -> 49
Date: Sat, 05 Dec 2026 18:22:07 +0000
Message-ID: <598052.patch.71c0f24d23a7@nixpkgs.nixlore.dev>
In-Reply-To: <598052@nixpkgs.nixlore.dev>
References: <598052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598052/commits/71c0f24d23a7c1b0c6b6811bb37da90afbedfde3
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the `-DNS3_WARNINGS_AS_ERRORS=OFF` flag since version 49 fixed
unused variable.
---
 pkgs/by-name/ns/ns-3/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ns/ns-3/package.nix b/pkgs/by-name/ns/ns-3/package.nix
index 5408376a0d27..1165cd45d95f 100644
--- a/pkgs/by-name/ns/ns-3/package.nix
+++ b/pkgs/by-name/ns/ns-3/package.nix
@@ -62,13 +62,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ns-3";
-  version = "47";
+  version = "49";
 
   src = fetchFromGitLab {
     owner = "nsnam";
     repo = "ns-3-dev";
     rev = "ns-3.${finalAttrs.version}";
-    hash = "sha256-Av5Ret1v4RLafvYvUtCEh4Xb1ZwU3CgNOcDlRJrJsn8=";
+    hash = "sha256-jYUWhpPxGnOjN11IiSzkCW2bqA7YxbgLYaX3NUW2vHI=";
   };
 
   nativeBuildInputs = [
@@ -142,7 +142,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DPython3_LIBRARY_DIRS=${pythonEnv}/lib"
     "-DPython3_INCLUDE_DIRS=${pythonEnv}/include"
     "-DPython3_EXECUTABLE=${pythonEnv}/bin/python"
-    "-DNS3_WARNINGS_AS_ERRORS=OFF"
     "-DNS3_PYTHON_BINDINGS=ON"
     "-DNS3_DES_METRICS=ON"
     "-DNS3_BINDINGS_INSTALL_DIR=${pythonEnv.sitePackages}"
