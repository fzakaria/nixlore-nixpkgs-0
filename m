From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] premake5: Apply patch to fix filtering with alias values
Date: Fri, 27 Feb 2026 12:18:54 +0000
Message-ID: <494797.patch.37504fb9ec7d@nixpkgs.nixlore.dev>
In-Reply-To: <494797@nixpkgs.nixlore.dev>
References: <494797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494797/commits/37504fb9ec7de539402eb83e6227c1b02da61996
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes edopro on aarch64-linux (uses now-aliased ARM64 architecture label).
---
 pkgs/development/tools/misc/premake/5.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
index 440833f67896..efa213aa0fde 100644
--- a/pkgs/development/tools/misc/premake/5.nix
+++ b/pkgs/development/tools/misc/premake/5.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 
   # build inputs
   cacert,
@@ -29,7 +30,16 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ];
 
-  patches = [ ./no-curl-ca.patch ];
+  patches = [
+    # https://github.com/premake/premake-core/issues/2614
+    (fetchpatch {
+      name = "0001-premake5-Fix-filters-using-alias-value.patch";
+      url = "https://github.com/premake/premake-core/commit/d01097bb38da6855beeef7158b8b04ab1e63249b.patch";
+      hash = "sha256-ZGhNUoXZbbW9ioFnAgPwypYhepoChtWF1SOCxs1WLj8=";
+    })
+
+    ./no-curl-ca.patch
+  ];
   postPatch = ''
     substituteInPlace contrib/curl/premake5.lua \
       --replace-fail "ca = nil" "ca = '${cacert}/etc/ssl/certs/ca-bundle.crt'"
