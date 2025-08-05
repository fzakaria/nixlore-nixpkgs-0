From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/9]_kompute:_add_upstream_patch_for_fmt_=E2=89=A5_11?=
Date: Tue, 05 Aug 2025 17:17:57 +0000
Message-ID: <431227.patch.240415924d50@nixpkgs.nixlore.dev>
In-Reply-To: <431227@nixpkgs.nixlore.dev>
References: <431227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431227/commits/240415924d50146d04af5274e9ee10d6a007d97b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kompute/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kompute/package.nix b/pkgs/by-name/ko/kompute/package.nix
index a0598a632626..8724169b5c9a 100644
--- a/pkgs/by-name/ko/kompute/package.nix
+++ b/pkgs/by-name/ko/kompute/package.nix
@@ -6,7 +6,7 @@
   cmake,
   vulkan-headers,
   vulkan-loader,
-  fmt_10,
+  fmt,
   spdlog,
   glslang,
   ninja,
@@ -43,6 +43,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/KomputeProject/kompute/commit/299b11fb4b8a7607c5d2c27e2735f26b06ae8e29.patch";
       sha256 = "sha256-JuoTQ+VjIdyF+I1IcT1ofbBjRS0Ibm2w6F2jrRJlx40=";
     })
+
+    # Fix the build with fmt ≥ 11.
+    (fetchpatch {
+      url = "https://github.com/KomputeProject/kompute/commit/e7985da9950bf75f00799f73b0e1d4ea7c24f0b2.patch";
+      hash = "sha256-sZf1lazaGaiRzry0Y+KE6z3FKm79gVKoSFyW0GN3TMM=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -50,7 +56,7 @@ stdenv.mkDerivation rec {
     ninja
   ];
   buildInputs = [
-    fmt_10
+    fmt
     spdlog
   ];
   propagatedBuildInputs = [
