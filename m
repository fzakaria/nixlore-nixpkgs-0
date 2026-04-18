From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-test-driver: fix handling of type-check-disabled case
Date: Sat, 18 Apr 2026 20:19:20 +0000
Message-ID: <511225.patch.ece6acc1e38c@nixpkgs.nixlore.dev>
In-Reply-To: <511225@nixpkgs.nixlore.dev>
References: <511225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511225/commits/ece6acc1e38c944b4bedad2bfc175b0d16e3506d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f1bcb61731224bd8440510fc620d3c51f3e51c85 did not handle this correctly,
causing failures (e.g. https://hydra.nixos.org/build/326659503/nixlog/2/tail)
---
 nixos/lib/test-driver/src/test_driver/__init__.py | 6 +++++-
 nixos/lib/testing/driver.nix                      | 2 ++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 20f668867da6..1e5a062b18c8 100644
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -174,7 +174,11 @@ def generate_driver_symbols() -> None:
             vlans=[],
             global_timeout=0,
             enable_ssh_backdoor=False,
-            test_script=Path("testScriptWithTypes"),
+            test_script=(
+                Path("testScriptWithTypes")
+                if (Path("testScriptWithTypes").is_file())
+                else Path("testScriptFile")
+            ),
         ),
         out_dir=Path(),
         logger=CompositeLogger([]),
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index f49f1fe199b1..c6802d61dd43 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -85,6 +85,8 @@ let
                 testScriptWithTypes
         ''}
 
+        echo -n "$testScript" > testScriptFile
+
         cp "${config.driverConfiguration.test_script}" $out/test-script
 
         ln -s ${testDriver}/bin/nixos-test-driver $out/bin/nixos-test-driver
