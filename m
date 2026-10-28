From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime: add intel-graphics-compiler to the ocloc rpath
Date: Wed, 28 Oct 2026 17:34:14 +0000
Message-ID: <580150.patch.17aef22a5388@nixpkgs.nixlore.dev>
In-Reply-To: <580150@nixpkgs.nixlore.dev>
References: <580150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580150/commits/17aef22a5388e67326caa70bcd869a6065e4aa8a
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libocloc dlopens libigdfcl, libigc, and libiga64
---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index 0e72e476a8b9..3fb80b399e16 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -65,7 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     } \
       $out/lib/intel-opencl/libigdrcl.so \
-      $out/lib/libze_intel_gpu.so.1
+      $out/lib/libze_intel_gpu.so.1 \
+      $out/lib/libocloc.so
   '';
 
   passthru = {
