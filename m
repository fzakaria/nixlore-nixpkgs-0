From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/tests/garage: replace mc with awscli in garage test
Date: Sun, 11 Oct 2026 21:33:37 +0000
Message-ID: <572974.patch.f3a1346c2489@nixpkgs.nixlore.dev>
In-Reply-To: <572974@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974/commits/f3a1346c2489a1db5244ae8be3d6fd7d8b0693af
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/garage/common.nix  | 30 +++++++++++++++++++++++-------
 nixos/tests/garage/default.nix |  2 +-
 2 files changed, 24 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/garage/common.nix b/nixos/tests/garage/common.nix
index 5928cc3c55a6..4990376af145 100644
--- a/nixos/tests/garage/common.nix
+++ b/nixos/tests/garage/common.nix
@@ -47,7 +47,7 @@
          return parse_api_key_data(output)
 
       def get_api_key(machine: BaseMachine, key_pattern: str) -> S3Key:
-         output = machine.succeed(f"garage key info {key_pattern}")
+         output = machine.succeed(f"garage key info --show-secret {key_pattern}")
          return parse_api_key_data(output)
 
       def parse_api_key_data(text) -> S3Key:
@@ -62,24 +62,40 @@
         except TypeError as e:
           raise ValueError(f"Cannot parse API key data. Missing required field(s): {e}")
 
+      def get_aws_env(s3_key: S3Key) -> str:
+        return (
+          f"AWS_ACCESS_KEY_ID={s3_key.key_id} "
+          f"AWS_SECRET_ACCESS_KEY={s3_key.secret_key} "
+          f"AWS_DEFAULT_REGION=garage"
+        )
+
       def test_bucket_writes(node):
         node.succeed("garage bucket create test-bucket")
         s3_key = create_api_key(node, "test-api-key")
         node.succeed("garage bucket allow --read --write test-bucket --key test-api-key")
         other_s3_key = get_api_key(node, 'test-api-key')
         assert other_s3_key.secret_key == other_s3_key.secret_key
-        node.succeed(
-          f"mc alias set test-garage http://[::1]:3900 {s3_key.key_id} {s3_key.secret_key} --api S3v4"
-        )
-        node.succeed("echo test | mc pipe test-garage/test-bucket/test.txt")
-        assert node.succeed("mc cat test-garage/test-bucket/test.txt").strip() == "test"
+
+        env = get_aws_env(s3_key)
+        endpoint = "--endpoint-url http://[::1]:3900"
+
+        node.succeed(f"echo test > /tmp/test.txt && {env} aws {endpoint} s3 cp /tmp/test.txt s3://test-bucket/test.txt")
+
+        node.succeed(f"{env} aws {endpoint} s3 cp s3://test-bucket/test.txt /tmp/downloaded.txt")
+        assert node.succeed("cat /tmp/downloaded.txt").strip() == "test"
 
       def test_bucket_over_http(node, bucket='test-bucket', url=None):
         if url is None:
            url = f"{bucket}.web.garage"
 
+        s3_key = get_api_key(node, 'test-api-key')
+        env = get_aws_env(s3_key)
+        endpoint = "--endpoint-url http://[::1]:3900"
+
         node.succeed(f'garage bucket website --allow {bucket}')
-        node.succeed(f'echo hello world | mc pipe test-garage/{bucket}/index.html')
+
+        node.succeed(f'echo -n "hello world" > /tmp/index.html && {env} aws {endpoint} s3 cp /tmp/index.html s3://{bucket}/index.html')
+
         assert (node.succeed(f"curl -H 'Host: {url}' http://localhost:3902")).strip() == 'hello world'
     '';
 }
diff --git a/nixos/tests/garage/default.nix b/nixos/tests/garage/default.nix
index 90ea67936c5e..2ac2c84c3005 100644
--- a/nixos/tests/garage/default.nix
+++ b/nixos/tests/garage/default.nix
@@ -44,7 +44,7 @@ let
         }
         // extraSettings;
       };
-      environment.systemPackages = [ pkgs.minio-client ];
+      environment.systemPackages = [ pkgs.awscli2 ];
 
       # Garage requires at least 1GiB of free disk space to run.
       virtualisation.diskSize = 2 * 1024;
