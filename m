From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [release-26.05] msgpack-c: apply patch for CVE-2026-130065
Date: Thu, 19 Nov 2026 00:02:31 +0000
Message-ID: <590168.patch.2d4e91e5b4dc@nixpkgs.nixlore.dev>
In-Reply-To: <590168@nixpkgs.nixlore.dev>
References: <590168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590168/commits/2d4e91e5b4dc0568ac1ec5f7061c16f0a38697c0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msgpack-c/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ms/msgpack-c/package.nix b/pkgs/by-name/ms/msgpack-c/package.nix
index 2e74d57a41a7..f8e604ecd37e 100644
--- a/pkgs/by-name/ms/msgpack-c/package.nix
+++ b/pkgs/by-name/ms/msgpack-c/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   gtest,
   zlib,
@@ -18,6 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-yL1+6w9l1Ccgrh8WXqvHv2yrb9QH+TrHIAFLXGoVuT0=";
   };
 
+  patches = [
+    # check destination capacity in msgpack_vrefbuffer_migrate
+    # fixes CVE-2026-130065
+    (fetchpatch {
+      url = "https://github.com/msgpack/msgpack-c/commit/1c47ce020a019a3d4246e6394176779ecdf9d502.patch";
+      hash = "sha256-ZtsCzg/E/qQJ8RqbCKLljCvqYveKhAqQED53kJTREjk=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
