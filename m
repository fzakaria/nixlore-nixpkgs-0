From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.psutil: skip failing test on aarch64-linux for python<3.13
Date: Thu, 01 Oct 2026 08:44:07 +0000
Message-ID: <568941.patch.b00c2ae91fa2@nixpkgs.nixlore.dev>
In-Reply-To: <568941@nixpkgs.nixlore.dev>
References: <568941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568941/commits/b00c2ae91fa23e28b7360d92b8cc04bbcaacc42a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psutil/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index 32de2a6c859c..20308a844428 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # build-system
   setuptools,
@@ -70,7 +71,14 @@ buildPythonPackage (finalAttrs: {
     "sensors_temperatures"
     "user"
     "test_disk_partitions" # problematic on Hydra's Linux builders, apparently
-  ];
+  ]
+  ++
+    lib.optionals ((pythonOlder "3.13") && stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
+      [
+        # Asserts that glibc holds live mmap'ed chunks, which depends on the allocation pattern.
+        # Fails with python312 on aarch64-linux: assert 0 > 0 (mmap_used)
+        "test_heap_info"
+      ];
 
   preCheck = ''
     rm -rf psutil
