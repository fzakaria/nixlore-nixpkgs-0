From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.torchWithXpu: disable fortify for SYCL sources
Date: Mon, 12 Oct 2026 17:31:35 +0000
Message-ID: <573288.patch.c61d4fa1e35d@nixpkgs.nixlore.dev>
In-Reply-To: <573288@nixpkgs.nixlore.dev>
References: <573288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573288/commits/c61d4fa1e35d5de67d2fbd7b696644e5b0b5965c
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With _FORTIFY_SOURCE, glibc turns small memcpys in device code (e.g.
c10::Half bit casts) into __memcpy_chk calls, which can't be resolved on
the GPU. ocloc then takes hours and tens of GB per GridSampler kernel.

The cc-wrapper re-adds -D_FORTIFY_SOURCE after user flags, so wrap
dpclang/dpclang++ to drop fortify from NIX_HARDENING_ENABLE (both the
plain and the salted variable) instead. Non-SYCL sources keep fortify.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_013xdWrVMgnMBQ8UaLQv53RJ
---
 .../python-modules/torch/source/default.nix   | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index a318cf9ac929..54e978752763 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -264,10 +264,29 @@ let
   # PyTorch's open-source SYCL toolchain support looks for `dpclang`/`dpclang++`.
   # intel-llvm ships those names, but only as unwrapped binaries; point them at the
   # cc-wrapped clang so that libc/libstdc++ headers and the SYCL headers are found.
+  # Fortify hardening is disabled for SYCL sources: _FORTIFY_SOURCE turns small
+  # memcpys in device code (e.g. c10::Half bit casts) into __memcpy_chk calls, which
+  # can't be resolved on the GPU and make IGC take hours and tens of GB per kernel.
+  # The cc-wrapper re-adds -D_FORTIFY_SOURCE after user flags, so -U doesn't work.
+  # Filter both variables: the wrapper appends NIX_HARDENING_ENABLE to the salted one.
+  # The host pass (sycl-host-cxx) inherits this, so it's built without fortify too.
+  mkDpclang =
+    name:
+    writeShellScript "dp${name}" ''
+      for var in NIX_HARDENING_ENABLE NIX_HARDENING_ENABLE_${stdenv.cc.suffixSalt}; do
+        [[ -v $var ]] || continue
+        hardening=()
+        for flag in ''${!var}; do
+          [[ $flag == fortify || $flag == fortify3 ]] || hardening+=("$flag")
+        done
+        export "$var=''${hardening[*]}"
+      done
+      exec ${intel-llvm}/bin/${name} "$@"
+    '';
   dpclang-wrapped = runCommand "dpclang-wrapped" { } ''
     mkdir -p $out/bin
-    ln -s ${intel-llvm}/bin/clang $out/bin/dpclang
-    ln -s ${intel-llvm}/bin/clang++ $out/bin/dpclang++
+    ln -s ${mkDpclang "clang"} $out/bin/dpclang
+    ln -s ${mkDpclang "clang++"} $out/bin/dpclang++
   '';
 
   # Use vendored CK as header only dep if rocmPackages' CK doesn't properly support targets
