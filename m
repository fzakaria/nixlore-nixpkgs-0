From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: use vendored doctest to fix build
Date: Thu, 23 Apr 2026 16:44:32 +0000
Message-ID: <512834.patch.aeaa320f015d@nixpkgs.nixlore.dev>
In-Reply-To: <512834@nixpkgs.nixlore.dev>
References: <512834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512834/commits/aeaa320f015db69c2879188ee90fcc5009ff8b26
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rspamd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 6e998f2600ee..8df563d20864 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   cmake,
-  doctest,
+  # doctest,
   fmt,
   perl,
   glib,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    doctest
+    # doctest
     fmt
     glib
     openssl
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DENABLE_BLAS=${if withBlas then "ON" else "OFF"}"
     "-DENABLE_FASTTEXT=ON"
     "-DENABLE_JEMALLOC=ON"
-    "-DSYSTEM_DOCTEST=ON"
+    "-DSYSTEM_DOCTEST=OFF" # https://github.com/rspamd/rspamd/issues/5994
     "-DSYSTEM_FMT=ON"
     "-DSYSTEM_XXHASH=ON"
     "-DSYSTEM_ZSTD=ON"
