From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.psutil: disable `heap_info` test for all python versions
Date: Thu, 08 Oct 2026 18:10:41 +0000
Message-ID: <571813.patch.b0952bdfba84@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/b0952bdfba8461d7c321977ff3ca2b0bb7ef7529
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failure has now also been observed for Python 3.13 [1]. This test
is probably simply too unreliable on `aarch64-linux` to be useful for
us.

Running `python -c "import psutil; print(psutil.heap_info())"` multiple
times gives inconsistent results on `aarch64-linux`, including frequent
zeros for `mmap_used`.

[1] https://hydra.nixos.org/build/348783552
---
 pkgs/development/python-modules/psutil/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index 20308a844428..23ddd1f76e28 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
 
   # build-system
   setuptools,
@@ -72,13 +71,11 @@ buildPythonPackage (finalAttrs: {
     "user"
     "test_disk_partitions" # problematic on Hydra's Linux builders, apparently
   ]
-  ++
-    lib.optionals ((pythonOlder "3.13") && stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
-      [
-        # Asserts that glibc holds live mmap'ed chunks, which depends on the allocation pattern.
-        # Fails with python312 on aarch64-linux: assert 0 > 0 (mmap_used)
-        "test_heap_info"
-      ];
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # Asserts that glibc holds live mmap'ed chunks, which depends on the allocation pattern.
+    # Fails on aarch64-linux: assert 0 > 0 (mmap_used)
+    "test_heap_info"
+  ];
 
   preCheck = ''
     rm -rf psutil
