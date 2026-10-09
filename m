From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psutil: disable failing test on aarch64-linux
Date: Fri, 09 Oct 2026 14:32:50 +0000
Message-ID: <572145.patch.9cb42a6b1472@nixpkgs.nixlore.dev>
In-Reply-To: <572145@nixpkgs.nixlore.dev>
References: <572145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572145/commits/9cb42a6b147234f44d508cf51d13640d20eecac0
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psutil/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index cb9886a4d418..29229f8c4a0f 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -7,6 +7,7 @@
   pytestCheckHook,
   pytest-instafail,
   pytest-xdist,
+  pythonOlder,
   gitUpdater,
 }:
 
@@ -62,7 +63,13 @@ buildPythonPackage rec {
     "sensors_temperatures"
     "user"
     "test_disk_partitions" # problematic on Hydra's Linux builders, apparently
-  ];
+  ]
+  ++
+    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64 && pythonOlder "3.13")
+      [
+        # mmap_used is 0 on aarch64-linux
+        "test_heap_info"
+      ];
 
   preCheck = ''
     rm -rf psutil
