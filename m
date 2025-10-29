From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfxreconstruct: 1.0.4 -> 1.0.4-unstable-2025-10-30
Date: Wed, 29 Oct 2025 14:53:02 +0000
Message-ID: <456742.patch.7a266d24eed3@nixpkgs.nixlore.dev>
In-Reply-To: <456742@nixpkgs.nixlore.dev>
References: <456742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456742/commits/7a266d24eed394b7869926e91c3fdf250ee06e33
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been no release supporting cmake 4 (and no general release in
the last year), so update to the latest commit.

Fixes the build with cmake 4.
---
 pkgs/by-name/gf/gfxreconstruct/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gf/gfxreconstruct/package.nix b/pkgs/by-name/gf/gfxreconstruct/package.nix
index b04642602e79..05d97039f45e 100644
--- a/pkgs/by-name/gf/gfxreconstruct/package.nix
+++ b/pkgs/by-name/gf/gfxreconstruct/package.nix
@@ -18,24 +18,16 @@
 
 stdenv.mkDerivation rec {
   pname = "gfxreconstruct";
-  version = "1.0.4";
+  version = "1.0.4-unstable-2025-10-30";
 
   src = fetchFromGitHub {
     owner = "LunarG";
     repo = "gfxreconstruct";
-    tag = "v${version}";
-    hash = "sha256-MuCdJoBFxKwDCOCltlU3oBS9elFS6F251dHjHcIb4Jg=";
+    rev = "4f1fa3aa9870b00404e6597283b2032a885303b3";
+    hash = "sha256-HwGmtkVQJirKikb37A/dQeEr3AWmqJMfBj46UKsS5m8=";
     fetchSubmodules = true;
   };
 
-  cmakeFlags = [
-    # The CMakeLists.txt is actually 3.10 compatible, but it specifies 3.5 as `CMAKE_VERSION_MINIMUM`
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
-  ];
-
-  # Workaround for "error: ... class std::__cxx11::wstring_convert' is deprecated [-Werror=deprecated-declarations]"
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-
   buildInputs = [
     libX11
     libxcb
@@ -72,6 +64,9 @@ stdenv.mkDerivation rec {
       --prefix VK_ADD_LAYER_PATH : "$out/share/vulkan/explicit_layer.d"
     wrapProgram $out/bin/gfxrecon-replay \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
+
+    # Remove unrelated files that got installed
+    rm -r $out/lib/{cmake,pkgconfig}
   '';
 
   meta = {
