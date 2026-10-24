From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-llvm: make SYCL device libraries reachable from the driver
Date: Sat, 24 Oct 2026 22:14:42 +0000
Message-ID: <578539.patch.2cc7f19734cf@nixpkgs.nixlore.dev>
In-Reply-To: <578539@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539/commits/2cc7f19734cf0b8b9edc76ae808db91a794d0376
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SYCL driver only searches <bindir>/../lib/dpcpp-<major>/sycl for its
device libraries (libsycl-*.bc), but output splitting installs them into
$lib. The driver then silently skips linking them, leaving device code
with unresolved calls to e.g. bf16 conversions and cmath functions, which
can make ahead-of-time compilation with ocloc take hours.

Symlink $out/lib/dpcpp-* to $lib/lib/dpcpp-*.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/in/intel-llvm/unwrapped.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
index 48c3a2d47cb1..89d78d644464 100644
--- a/pkgs/by-name/in/intel-llvm/unwrapped.nix
+++ b/pkgs/by-name/in/intel-llvm/unwrapped.nix
@@ -331,6 +331,15 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "lib/clang/${llvmMajorVersion}" "$lib"
     substituteInPlace "$dev/include/clang/Config/config.h" \
       --replace-fail "../lib/clang/${llvmMajorVersion}" "$lib/lib/clang/${llvmMajorVersion}"
+
+    # The SYCL driver only looks for its device libraries (libsycl-*.bc) under
+    # <bindir>/../lib/dpcpp-<major>/sycl, but they're installed into $lib.
+    # Without them it silently skips linking them, leaving unresolved calls
+    # (e.g. bf16 conversions, cmath) in device code.
+    mkdir -p $out/lib
+    for dir in $lib/lib/dpcpp-*; do
+      ln -s "$dir" "$out/lib/$(basename "$dir")"
+    done
   '';
 
   passthru = {
