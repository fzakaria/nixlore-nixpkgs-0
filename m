From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] casacore: fix build with GCC 16
Date: Fri, 09 Oct 2026 07:35:19 +0000
Message-ID: <572035.patch.9d734df99868@nixpkgs.nixlore.dev>
In-Reply-To: <572035@nixpkgs.nixlore.dev>
References: <572035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572035/commits/9d734df99868919a02aea75516a2991ba8db5ecf
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casacore/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ca/casacore/package.nix b/pkgs/by-name/ca/casacore/package.nix
index 13323464fef4..e3bb41b2d06b 100644
--- a/pkgs/by-name/ca/casacore/package.nix
+++ b/pkgs/by-name/ca/casacore/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   gfortran,
   flex,
@@ -87,6 +88,13 @@ stdenv.mkDerivation (finalAttrs: {
     # leaving it empty, and remove hardcoded absolute cmake build paths from
     # Cflags (which would embed /nix/store paths from the build environment).
     ./casacore-pkgconfig.patch
+
+    # Fix undefined Dysco encoder template symbols with GCC 16
+    (fetchpatch {
+      url = "https://github.com/casacore/casacore/commit/60923a924d6380de04ee32042290c7e7426e3509.patch";
+      includes = [ "tables/Dysco/*" ];
+      hash = "sha256-j/Ukc6hvfGpWTlw3YZDjgu/UihFxfOoHMatpPP9KcO8=";
+    })
   ];
 
   enableParallelBuilding = true;
