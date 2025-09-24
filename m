From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Wed, 24 Sep 2025 01:46:39 +0000
Message-ID: <442479.c3326152905@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3326152905
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also @ConnorBaker **I noticed you mentioned a different variant of this issue in your cudaPackages repo**: https://github.com/ConnorBaker/cuda-packages where you say:

> Discovered in the process of examining saxpy's build, using declare NIX_DEBUG=4 and export NIX_DEBUG=4 yield different logs and results!
**Only export shows the before and after flags used with toolchain invocations -- declare does not!**
**Only declare yields an output with the same RUNPATH as the original -- with export, entries are missing!**

**and I wanted to let you know that that issue is also resolved now**, for the same reasons as I provided in this PR description. **I verified that was the case with this bash script**:
```
export NIXPKGS_ALLOW_UNFREE=1
common_flags="--impure --no-substitute -L .#cudaPackages_12.saxpy"

rm -f result
nix build $common_flags |& tee base.log
cp -L result/bin/saxpy saxpy.base

rm -f result
declare NIX_DEBUG=4
nix build $common_flags |& tee decl4.log
cp -L result/bin/saxpy saxpy.decl4

rm -f result
export NIX_DEBUG=4
nix build $common_flags |& tee exp4.log
cp -L result/bin/saxpy saxpy.exp4

echo "== RUNPATHs (should all be identical if fixed) =="
for f in base decl4 exp4; do
  echo "--- saxpy.$f"
  patchelf --print-rpath saxpy.$f
done

echo "== DIFF RUNPATH =="
diff -u <(patchelf --print-rpath saxpy.base)  <(patchelf --print-rpath saxpy.decl4) || true
diff -u <(patchelf --print-rpath saxpy.base)  <(patchelf --print-rpath saxpy.exp4)  || true

echo "== HASHES (should match if fixed) =="
sha256sum saxpy.base saxpy.decl4 saxpy.exp4
echo "== DIFF HASHES =="
diff -u <(sha256sum saxpy.base) <(sha256sum saxpy.decl4) || true
diff -u <(sha256sum saxpy.base) <(sha256sum saxpy.exp4)  || true

echo "== LOGS show extra toolchain lines only when exported (expected) =="
echo "--- base (no NIX_DEBUG) ---"
grep -Ei 'cc|ld|flags|invocation' base.log | head -n 20 || true
echo "--- decl4 (declare only) ---"
grep -Ei 'cc|ld|flags|invocation' decl4.log | head -n 20 || true
echo "--- exp4 (exported) ---"
grep -Ei 'cc|ld|flags|invocation' exp4.log | head -n 50 || true

echo "== Cache check (should see compilation, not 'copying path from https://cache.nixos.org') =="
grep -E 'copying path.*cache.nixos.org' base.log decl4.log exp4.log || echo "OK: no cache hits seen"
```
and **got the following results**:

> == RUNPATHs (should all be identical if fixed) ==
--- **saxpy.base**
/run/opengl-driver/lib:/nix/store/cwy7010iwla9b2v1fx82sp66v12r913x-libcublas-12.8.4.1-lib/lib:/nix/store/xccbzbpcn8r506zdvhvbkqkilhlrh3c5-cuda_cudart-12.8.90-lib/lib:/nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib:/nix/store/ysdkxvcvy2sy36sqigkyqanixm76z2xh-gcc-14.3.0-lib/lib
--- **saxpy.decl4**
/run/opengl-driver/lib:/nix/store/cwy7010iwla9b2v1fx82sp66v12r913x-libcublas-12.8.4.1-lib/lib:/nix/store/xccbzbpcn8r506zdvhvbkqkilhlrh3c5-cuda_cudart-12.8.90-lib/lib:/nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib:/nix/store/ysdkxvcvy2sy36sqigkyqanixm76z2xh-gcc-14.3.0-lib/lib
--- **saxpy.exp4**
/run/opengl-driver/lib:/nix/store/cwy7010iwla9b2v1fx82sp66v12r913x-libcublas-12.8.4.1-lib/lib:/nix/store/xccbzbpcn8r506zdvhvbkqkilhlrh3c5-cuda_cudart-12.8.90-lib/lib:/nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib:/nix/store/ysdkxvcvy2sy36sqigkyqanixm76z2xh-gcc-14.3.0-lib/lib
== DIFF RUNPATH ==
== HASHES (should match if fixed) ==
8b0beb33cb287d6491295e9ca8d818e8279c88455c367bd82aefd4ef45219d3f  saxpy.base
8b0beb33cb287d6491295e9ca8d818e8279c88455c367bd82aefd4ef45219d3f  saxpy.decl4
8b0beb33cb287d6491295e9ca8d818e8279c88455c367bd82aefd4ef45219d3f  saxpy.exp4
== DIFF HASHES ==
--- /dev/fd/63	2025-09-23 21:37:31.196386100 -0400
+++ /dev/fd/62	2025-09-23 21:37:31.204386295 -0400
@@ -1 +1 @@
-8b0beb33cb287d6491295e9ca8d818e8279c88455c367bd82aefd4ef45219d3f  saxpy.base
+8b0beb33cb287d6491295e9ca8d818e8279c88455c367bd82aefd4ef45219d3f  saxpy.decl4
--- /dev/fd/63	2025-09-23 21:37:31.238387123 -0400
+++ /dev/fd/62	2025-09-23 21:37:31.223386758 -0400
@@ -1 +1 @@
-8b0beb33cb287d6491295e9ca8d818e8279c88455c367bd82aefd4ef45219d3f  saxpy.base
+8b0beb33cb287d6491295e9ca8d818e8279c88455c367bd82aefd4ef45219d3f  saxpy.exp4
== LOGS show extra toolchain lines only when exported (expected) ==
--- base (no NIX_DEBUG) ---
--- decl4 (declare only) ---
--- exp4 (exported) ---
== Cache check (should see compilation, not 'copying path from https://cache.nixos.org') ==
OK: no cache hits seen

**which shows that `declare NIX_DEBUG=4`, `export NIX_DEBUG=4`, and `export NIX_DEBUG=1` all produce identical RUNPATHs (patchelf --print-rpath …) and identical SHA256s of the binary**. The logs differ slightly, but in an expected way: Extra debug output appears only when NIX_DEBUG is exported (as expected, because only exported vars reach child processes and builders).

(Hopefully this isn't too verbose, just noticed this in your repo and wanted to communicate that it was no longer an issue)
