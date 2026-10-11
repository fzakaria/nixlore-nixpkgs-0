From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arrow-cpp: disable jemalloc on loongarch64-linux
Date: Sun, 11 Oct 2026 20:26:14 +0000
Message-ID: <572950.patch.55aba5025894@nixpkgs.nixlore.dev>
In-Reply-To: <572950@nixpkgs.nixlore.dev>
References: <572950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572950/commits/55aba50258944bf76ff565f48f282ddc11a6df91
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrow-cpp/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index dd34b8b68182..11512ff8e5c8 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -56,8 +56,14 @@
   enableFlight ? stdenv.buildPlatform == stdenv.hostPlatform,
   # Disable also on RiscV
   # configure: error: cannot determine number of significant virtual address bits
+  # On LoongArch64, tests fail with:
+  # /build/source/cpp/src/arrow/memory_pool_test.cc:249: Failure
+  # The difference between retained - retained0 and 0 is 98304, which exceeds 40000
   enableJemalloc ?
-    !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isAarch64 && !stdenv.hostPlatform.isRiscV64,
+    !stdenv.hostPlatform.isDarwin
+    && !stdenv.hostPlatform.isAarch64
+    && !stdenv.hostPlatform.isLoongArch64
+    && !stdenv.hostPlatform.isRiscV64,
   enableS3 ? true,
   # google-cloud-cpp fails to build on RiscV
   enableGcs ? !stdenv.hostPlatform.isRiscV64,
