From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valhalla: get working on macOS
Date: Thu, 13 Aug 2026 09:25:43 +0000
Message-ID: <552222.patch.8f5ceea3603f@nixpkgs.nixlore.dev>
In-Reply-To: <552222@nixpkgs.nixlore.dev>
References: <552222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552222/commits/8f5ceea3603fcf5184c0fcdd154ce96766b4ceeb
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prime-server/package.nix        | 13 +++++++++++--
 pkgs/development/libraries/valhalla/default.nix |  7 ++++++-
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prime-server/package.nix b/pkgs/by-name/pr/prime-server/package.nix
index 0ec46b18d873..fecc0f89387d 100644
--- a/pkgs/by-name/pr/prime-server/package.nix
+++ b/pkgs/by-name/pr/prime-server/package.nix
@@ -33,8 +33,17 @@ stdenv.mkDerivation (finalAttrs: {
     libsodium
   ];
 
-  # https://github.com/kevinkreiser/prime_server/issues/95
-  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=unused-variable" ];
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      # https://github.com/kevinkreiser/prime_server/issues/95
+      "-Wno-error=unused-variable"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # logging.hpp calls sprintf, which the macOS SDK marks deprecated. The
+      # build uses -Werror, so the deprecation stops it.
+      "-Wno-error=deprecated-declarations"
+    ]
+  );
 
   meta = {
     description = "Non-blocking (web)server API for distributed computing and SOA based on zeromq";
diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
index 565477d03b26..d04e95489d14 100644
--- a/pkgs/development/libraries/valhalla/default.nix
+++ b/pkgs/development/libraries/valhalla/default.nix
@@ -49,6 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_TESTS" false)
     (lib.cmakeBool "ENABLE_SINGLE_FILES_WERROR" false)
     (lib.cmakeBool "PREFER_EXTERNAL_DEPS" true)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # On darwin Valhalla only looks at the Homebrew paths
+    (lib.cmakeFeature "SQLITE3_INCLUDE_DIR" "${lib.getDev sqlite}/include")
+    (lib.cmakeFeature "SQLITE3_LIBRARY" "${lib.getLib sqlite}/lib/libsqlite3.dylib")
   ];
 
   buildInputs = [
@@ -83,6 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.Thra11 ];
     pkgConfigModules = [ "libvalhalla" ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
