From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] prime-server: 0.7.0 -> 0.13.1
Date: Fri, 31 Jul 2026 11:44:31 +0000
Message-ID: <547724.patch.802936fc79f7@nixpkgs.nixlore.dev>
In-Reply-To: <547724@nixpkgs.nixlore.dev>
References: <547724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547724/commits/802936fc79f73601cfeed153648c644912ec4695
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kevinkreiser/prime_server/issues/95 was fixed in the meantime
---
 pkgs/by-name/pr/prime-server/package.nix | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/pr/prime-server/package.nix b/pkgs/by-name/pr/prime-server/package.nix
index fecc0f89387d..30c6dcbcb7e6 100644
--- a/pkgs/by-name/pr/prime-server/package.nix
+++ b/pkgs/by-name/pr/prime-server/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prime-server";
-  version = "0.7.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "kevinkreiser";
     repo = "prime_server";
     tag = finalAttrs.version;
-    sha256 = "0izmmvi3pvidhlrgfpg4ccblrw6fil3ddxg5cfxsz4qbh399x83w";
+    hash = "sha256-B6vy/y4PDEpnxXuMpAisBq5avNpW84q/+9zbuNBOnko=";
     fetchSubmodules = true;
   };
 
@@ -26,25 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
   ];
-  buildInputs = [
+  buildInputs = [ libsodium ];
+  propagatedBuildInputs = [
     curl
-    zeromq
     czmq
-    libsodium
+    zeromq
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    [
-      # https://github.com/kevinkreiser/prime_server/issues/95
-      "-Wno-error=unused-variable"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # logging.hpp calls sprintf, which the macOS SDK marks deprecated. The
-      # build uses -Werror, so the deprecation stops it.
-      "-Wno-error=deprecated-declarations"
-    ]
-  );
-
   meta = {
     description = "Non-blocking (web)server API for distributed computing and SOA based on zeromq";
     homepage = "https://github.com/kevinkreiser/prime_server";
