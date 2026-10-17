From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime: set RUNPATH of the Level Zero driver
Date: Sat, 17 Oct 2026 07:13:17 +0000
Message-ID: <575155.patch.e2c4b8bb07d3@nixpkgs.nixlore.dev>
In-Reply-To: <575155@nixpkgs.nixlore.dev>
References: <575155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575155/commits/e2c4b8bb07d3e385a8ec25254e752243400c8716
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libze_intel_gpu.so dlopens libigc.so.2 and libigdfcl.so.2 from
intel-graphics-compiler, but only libigdrcl.so had them in its
RUNPATH. Without LD_LIBRARY_PATH, Level Zero aborted in
command_stream_receiver.cpp on zeInit.
---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index b7147f0bb4dc..43e11d7058fe 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -64,7 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
         stdenv.cc.cc
       ]
     } \
-      $out/lib/intel-opencl/libigdrcl.so
+      $out/lib/intel-opencl/libigdrcl.so \
+      $out/lib/libze_intel_gpu.so.1
   '';
 
   passthru = {
