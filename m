From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrootd: disable FUSE before upstream bumps to FUSE 3
Date: Sun, 25 Oct 2026 18:02:12 +0000
Message-ID: <578924.patch.b708df7d667e@nixpkgs.nixlore.dev>
In-Reply-To: <578924@nixpkgs.nixlore.dev>
References: <578924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578924/commits/b708df7d667e3ae28d7564357bd134a96ca04bb1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrootd/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xr/xrootd/package.nix b/pkgs/by-name/xr/xrootd/package.nix
index a601c69a932f..359dcfaea817 100644
--- a/pkgs/by-name/xr/xrootd/package.nix
+++ b/pkgs/by-name/xr/xrootd/package.nix
@@ -9,7 +9,6 @@
   pkg-config,
   curl,
   isa-l,
-  fuse,
   libkrb5,
   libuuid,
   libxcrypt,
@@ -79,10 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     scitokens-cpp
     zlib
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    # https://github.com/xrootd/xrootd/blob/5b5a1f6957def2816b77ec773c7e1bfb3f1cfc5b/cmake/XRootDFindLibs.cmake#L58
-    fuse
-  ]
   ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
     isa-l # not available on Apple silicon
     systemd # only available on specific non-static Linux platforms
@@ -121,7 +116,9 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeFeature "XRootD_VERSION_STRING" finalAttrs.version)
     (lib.cmakeBool "FORCE_ENABLED" true)
-    (lib.cmakeBool "ENABLE_FUSE" (!stdenv.hostPlatform.isDarwin)) # XRootD doesn't support MacFUSE
+    # TODO(@ShamrockLee): Turn on for Linux after XRootD migrates to FUSE 3.
+    # See https://github.com/xrootd/xrootd/issues/2423
+    (lib.cmakeBool "ENABLE_FUSE" false)
     (lib.cmakeBool "ENABLE_MACAROONS" false)
     (lib.cmakeBool "ENABLE_PYTHON" false) # built separately
     (lib.cmakeBool "ENABLE_SCITOKENS" true)
