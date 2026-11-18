From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cmake: prefer replaceVars over substituteInPlace
Date: Wed, 18 Nov 2026 16:36:04 +0000
Message-ID: <589988.patch.640c83127d40@nixpkgs.nixlore.dev>
In-Reply-To: <589988@nixpkgs.nixlore.dev>
References: <589988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589988/commits/640c83127d40ab40177611352d5885f2b6a9346a
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 1de957b59308..38a7cf7b392d 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -65,7 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./nixpkgs-cmake-prefix-path.patch
 
     # Add the libc paths from the compiler wrapper.
-    ./add-nixpkgs-libc-paths.patch
+    (replaceVars ./add-nixpkgs-libc-paths.patch {
+      libc_dev = lib.getDev stdenv.cc.libc;
+      libc_lib = lib.getLib stdenv.cc.libc;
+    })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (replaceVars ./darwin-binary-paths.patch {
@@ -138,10 +141,6 @@ stdenv.mkDerivation (finalAttrs: {
   dontAddStaticConfigureFlags = true;
 
   preConfigure = ''
-    substituteInPlace Modules/Platform/UnixPaths.cmake \
-      --subst-var-by libc_bin ${lib.getBin stdenv.cc.libc} \
-      --subst-var-by libc_dev ${lib.getDev stdenv.cc.libc} \
-      --subst-var-by libc_lib ${lib.getLib stdenv.cc.libc}
     # CC_FOR_BUILD and CXX_FOR_BUILD are used to bootstrap cmake
     configureFlags=("--parallel=''${NIX_BUILD_CORES:-1}" "CC=$CC_FOR_BUILD" "CXX=$CXX_FOR_BUILD" ''${configureFlags[@]} ''${cmakeFlags[@]})
   ''
