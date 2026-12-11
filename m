From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] geographiclib: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:38:38 +0000
Message-ID: <600706.patch.6ccfab763a95@nixpkgs.nixlore.dev>
In-Reply-To: <600706@nixpkgs.nixlore.dev>
References: <600706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600706/commits/6ccfab763a953a6ba8a335bf7687d2fc85206506
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geographiclib/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ge/geographiclib/package.nix b/pkgs/by-name/ge/geographiclib/package.nix
index 34069f754fd7..732d615d982f 100644
--- a/pkgs/by-name/ge/geographiclib/package.nix
+++ b/pkgs/by-name/ge/geographiclib/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   doxygen,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,11 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     doxygen
   ];
 
+  # Shebangs of geographiclib-get-* scripts
+  buildInputs = [ bashNonInteractive ];
+
   cmakeFlags = [
     (lib.cmakeBool "BUILD_DOCUMENTATION" true)
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
