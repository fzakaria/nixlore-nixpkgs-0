From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fflas-ffpack: do not use _mm_permute_ps for simd128_float
Date: Sun, 29 Mar 2026 16:08:31 +0000
Message-ID: <504738.patch.d2115b639f38@nixpkgs.nixlore.dev>
In-Reply-To: <504738@nixpkgs.nixlore.dev>
References: <504738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504738/commits/d2115b639f38f0208753d0c651d055b68220d638
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/fflas-ffpack/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ff/fflas-ffpack/package.nix b/pkgs/by-name/ff/fflas-ffpack/package.nix
index 07c425bb387d..6bd573e884b0 100644
--- a/pkgs/by-name/ff/fflas-ffpack/package.nix
+++ b/pkgs/by-name/ff/fflas-ffpack/package.nix
@@ -31,6 +31,11 @@ stdenv.mkDerivation rec {
       hash = "sha256-COJxb1Y47rLBogJuXzznKHOSs9gAX1BtN+j8pEqOhLY=";
       excludes = [ "benchmarks/*" ];
     })
+    (fetchpatch2 {
+      name = "do-not-use-_mm_permute_ps-for-simd128_float.patch";
+      url = "https://github.com/linbox-team/fflas-ffpack/commit/be33b602ecdef543a30ea494899b08610c7e0a74.patch?full_index=1";
+      hash = "sha256-YWUFnPViXwyyHLXuewX6KQsgUiwgl6vfYnZX2JzgkE4=";
+    })
   ];
 
   nativeCheckInputs = [
