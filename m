From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdl: enable and fix tests
Date: Wed, 24 Jun 2026 04:52:25 +0000
Message-ID: <534814.patch.64e7d1d6d5c5@nixpkgs.nixlore.dev>
In-Reply-To: <534814@nixpkgs.nixlore.dev>
References: <534814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534814/commits/64e7d1d6d5c5b42cb235b85a6f4a8940ecb8df7a
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/linux-msm/qdl/pull/272
---
 pkgs/by-name/qd/qdl/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index bde84a5f85f2..638297fea0f3 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -11,6 +11,7 @@
   cmocka,
   ninja,
   nix-update-script,
+  zip,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/linux-msm/qdl/commit/6f8700ed81b3614baa12786a9845c9abeab1e178.patch";
       hash = "sha256-fDC34Wq4MadDDLHVQ5zuRKE2zD2dOMTU8EGINcJTYuI=";
     })
+    # fix test linking
+    (fetchpatch2 {
+      url = "https://github.com/igoropaniuk/qdl/commit/a1d5e232326b97cbfd63f2d49caa9e0cc7950ab1.patch";
+      hash = "sha256-RRU1YfgeVhQ4g1NYIfgoGm5/1objVTslFXeCfuCMULE=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -37,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     cmocka
     ninja
+    zip
   ];
   buildInputs = [
     libxml2
@@ -44,14 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
     libzip
   ];
 
+  doCheck = true;
+
   mesonFlags = [
     "--prefix=${placeholder "out"}"
     "-DVERSION=${finalAttrs.src.rev}"
-
-    # Tests currently fail to link but seem rather new
-    # https://github.com/linux-msm/qdl/issues/260
-    # test_contents_selectors.c:(.text+0x234e): undefined reference to `firehose_alloc_op'
-    "-Dtests=disabled"
   ];
 
   enableParallelBuilding = true;
