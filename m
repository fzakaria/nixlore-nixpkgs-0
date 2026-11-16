From: "Melanie Scheirer" <mel@nie.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.psutil: Always disable test_heap_info test
Date: Mon, 16 Nov 2026 08:24:53 +0000
Message-ID: <588926.patch.4236da5423fb@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/4236da5423fb3573e0d3a9c7fa036c8479ea6c3b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psutil/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index b229a8882854..e2bbcc85cf82 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -69,11 +69,7 @@ buildPythonPackage (finalAttrs: {
     "sensors_temperatures"
     "user"
     "test_disk_partitions" # problematic on Hydra's Linux builders, apparently
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    # Asserts that glibc holds live mmap'ed chunks, which depends on the allocation pattern.
-    # Fails on aarch64-linux: assert 0 > 0 (mmap_used)
-    "test_heap_info"
+    "test_heap_info" # depends on exact allocation pattern
   ];
 
   preCheck = ''
