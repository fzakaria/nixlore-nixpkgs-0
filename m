From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] intel-compute-runtime: add intel-graphics-compiler to ocloc and Level Zero rpath
Date: Mon, 12 Oct 2026 17:31:30 +0000
Message-ID: <573288.patch.7a1dc5ccffe3@nixpkgs.nixlore.dev>
In-Reply-To: <573288@nixpkgs.nixlore.dev>
References: <573288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573288/commits/7a1dc5ccffe39036f7729c6568d2311e61b7c78a
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocloc and the Level Zero driver dlopen() libigc and libigdfcl, which
failed to load outside of an environment that provides them through
LD_LIBRARY_PATH (e.g. inside a build sandbox).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index b7147f0bb4dc..536547f467ba 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -65,6 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     } \
       $out/lib/intel-opencl/libigdrcl.so
+
+    # ocloc and the Level Zero driver dlopen() libigc/libigdfcl
+    for f in $out/lib/libocloc.so $(readlink -f $out/lib/libze_intel_gpu.so.1); do
+      patchelf --add-rpath ${lib.makeLibraryPath [ intel-graphics-compiler ]} "$f"
+    done
   '';
 
   passthru = {
