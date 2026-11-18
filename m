From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cmake: clean up doCheck logic
Date: Wed, 18 Nov 2026 16:36:03 +0000
Message-ID: <589988.patch.641ccd8fb53d@nixpkgs.nixlore.dev>
In-Reply-To: <589988@nixpkgs.nixlore.dev>
References: <589988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589988/commits/641ccd8fb53da4f2a5ad8ebfbed88f16d05bbf71
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index ea64a7b03bf6..1de957b59308 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -192,11 +192,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     (lib.cmakeBool "CMAKE_USE_OPENSSL" useOpenSSL)
     (lib.cmakeBool "BUILD_CursesDialog" cursesUI)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isStatic [
-    # kwsys's DynamicLoader test is inimical to -static
-    # doCheck is off anyway so just skip building tests
-    (lib.cmakeBool "BUILD_TESTING" false)
+
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
   ];
 
   # make install attempts to use the just-built cmake
@@ -207,7 +204,8 @@ stdenv.mkDerivation (finalAttrs: {
   dontUseCmakeConfigure = true;
   enableParallelBuilding = true;
 
-  doCheck = false; # fails
+  # NOTE: if you consider enabling this in the future, make sure to check the static build since kwsys's DynamicLoader test is inimical to -static
+  doCheck = false;
 
   passthru.updateScript = gitUpdater {
     url = "https://gitlab.kitware.com/cmake/cmake.git";
