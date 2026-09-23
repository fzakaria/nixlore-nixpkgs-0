From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rustfs: migrate test from minio-client to rustfs-rc
Date: Wed, 23 Sep 2026 23:55:15 +0000
Message-ID: <566359.patch.08bf42beb89e@nixpkgs.nixlore.dev>
In-Reply-To: <566359@nixpkgs.nixlore.dev>
References: <566359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566359/commits/08bf42beb89e723fa32f82d007c973afff7de38e
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rustfs.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/rustfs.nix b/nixos/tests/rustfs.nix
index 7cace30e3bfc..05647d993630 100644
--- a/nixos/tests/rustfs.nix
+++ b/nixos/tests/rustfs.nix
@@ -53,17 +53,20 @@ in
         );
       };
 
-      environment.systemPackages = with pkgs; [ minio-client ];
+      environment.systemPackages = with pkgs; [ rustfs-cli ];
     };
 
   testScript = /* python */ ''
     machine.wait_for_unit("rustfs.service")
 
-    machine.succeed("mc alias set rustfs http://localhost:9000 ${accessKey} ${secretKey} --api s3v4")
-    machine.succeed("mc mb rustfs/test-bucket")
+    machine.succeed("rc alias set rustfs http://localhost:9000 ${accessKey} ${secretKey}")
+    machine.succeed("rc bucket create rustfs/test-bucket")
     machine.succeed("${rustfsPythonScript}")
-    assert "test-bucket" in machine.succeed("mc ls rustfs")
-    assert "Test from Python" in machine.succeed("mc cat rustfs/test-bucket/test.txt")
-    machine.succeed("mc rb --force rustfs/test-bucket")
+    assert "test-bucket" in machine.succeed("rc bucket list rustfs")
+    assert "Test from Python" in machine.succeed("rc object show rustfs/test-bucket/test.txt")
+    machine.succeed("rc object remove rustfs/test-bucket/test.txt")
+    assert "test.txt" not in machine.succeed("rc bucket list rustfs/test-bucket")
+    machine.succeed("rc bucket remove rustfs/test-bucket")
+    assert "test-bucket" not in machine.succeed("rc bucket list rustfs")
   '';
 }
