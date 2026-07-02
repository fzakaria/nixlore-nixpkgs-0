From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] namecoind: 28.0 -> 31.0
Date: Thu, 02 Jul 2026 21:33:22 +0000
Message-ID: <537950.patch.5cfe5f334312@nixpkgs.nixlore.dev>
In-Reply-To: <537950@nixpkgs.nixlore.dev>
References: <537950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537950/commits/5cfe5f334312289d87538588abbf795b24029de7
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namecoind/package.nix | 28 ++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/na/namecoind/package.nix b/pkgs/by-name/na/namecoind/package.nix
index 6e212b63afcd..465d079b0984 100644
--- a/pkgs/by-name/na/namecoind/package.nix
+++ b/pkgs/by-name/na/namecoind/package.nix
@@ -5,11 +5,12 @@
   python3,
   boost,
   libevent,
-  autoreconfHook,
   db4,
   miniupnpc,
   sqlite,
   pkg-config,
+  cmake,
+  ninja,
   util-linux,
   hexdump,
   zeromq,
@@ -20,18 +21,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "namecoind";
-  version = "28.0";
+  version = "31.0";
 
   src = fetchFromGitHub {
     owner = "namecoin";
     repo = "namecoin-core";
     tag = "nc${finalAttrs.version}";
-    hash = "sha256-r6rVgPrKz7nZ07oXw7KmVhGF4jVn6L+R9YHded+3E9k=";
+    fetchSubmodules = true;
+    hash = "sha256-jgkyLWJr7+wFTOazxkS8fJV4544dyIOAZf2zorL7KXY=";
   };
 
   nativeBuildInputs = [
-    autoreconfHook
     pkg-config
+    cmake
+    ninja
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linux ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ hexdump ]
@@ -42,37 +45,36 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     libevent
-    db4
     miniupnpc
     zeromq
     zlib
   ]
   ++ lib.optionals withWallet [ sqlite ]
-  # building with db48 (for legacy descriptor wallet support) is broken on Darwin
   ++ lib.optionals (withWallet && !stdenv.hostPlatform.isDarwin) [ db4 ];
 
   enableParallelBuilding = true;
 
-  configureFlags = [
-    "--with-boost-libdir=${boost.out}/lib"
-    "--disable-bench"
-    "--disable-gui-tests"
+  cmakeFlags = [
+    "-DBOOST_ROOT=${boost.out}"
+    "-DBUILD_BENCH=OFF"
+    "-DBUILD_TESTS=OFF"
+    "-DBUILD_GUI=OFF"
+    "-DENABLE_IPC=OFF"
   ]
   ++ lib.optionals (!withWallet) [
-    "--disable-wallet"
+    "-DENABLE_WALLET=OFF"
   ];
 
   nativeCheckInputs = [ python3 ];
 
   doCheck = true;
-
   checkFlags = [ "LC_ALL=en_US.UTF-8" ];
 
   meta = {
     description = "Decentralized open source information registration and transfer system based on the Bitcoin cryptocurrency";
     homepage = "https://namecoin.org";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.lukas-sgx ];
     platforms = lib.platforms.linux;
   };
 })
