From: "Robin Rittsteiger" <robinrittsteiger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/versitygw: extract S3 test helper
Date: Thu, 26 Nov 2026 21:54:04 +0000
Message-ID: <593874.patch.347bfa0839b6@nixpkgs.nixlore.dev>
In-Reply-To: <593874@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874/commits/347bfa0839b60640acda266d0078fa411cd1eee5
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-terra)
---
 nixos/tests/versitygw-check-s3.py | 62 ++++++++++++++++++++++++++
 nixos/tests/versitygw.nix         | 72 ++-----------------------------
 2 files changed, 65 insertions(+), 69 deletions(-)
 create mode 100644 nixos/tests/versitygw-check-s3.py

diff --git a/nixos/tests/versitygw-check-s3.py b/nixos/tests/versitygw-check-s3.py
new file mode 100644
index 000000000000..82158804095a
--- /dev/null
+++ b/nixos/tests/versitygw-check-s3.py
@@ -0,0 +1,62 @@
+import json
+import sys
+
+import boto3
+from botocore.config import Config
+from botocore.exceptions import ClientError
+
+
+def client(access, secret):
+    return boto3.client(
+        "s3", endpoint_url="http://127.0.0.1:7070",
+        region_name="us-east-1", aws_access_key_id=access,
+        aws_secret_access_key=secret,
+        config=Config(s3={"addressing_style": "path"}),
+    )
+
+
+root = client("fixture-root", "fixture-root-secret")
+reader = client("fixture-reader", "fixture-reader-secret")
+bucket = "test-bucket"
+if sys.argv[1] == "external-storage":
+    root.create_bucket(Bucket=bucket)
+    root.put_bucket_versioning(
+        Bucket=bucket, VersioningConfiguration={"Status": "Enabled"},
+    )
+    first = root.put_object(
+        Bucket=bucket, Key="versioned", Body=b"first",
+        Metadata={"revision": "first"},
+    )["VersionId"]
+    second = root.put_object(
+        Bucket=bucket, Key="versioned", Body=b"second",
+        Metadata={"revision": "second"},
+    )["VersionId"]
+    assert first != second
+    for version, body in [(first, b"first"), (second, b"second")]:
+        response = root.get_object(
+            Bucket=bucket, Key="versioned", VersionId=version,
+        )
+        assert response["Body"].read() == body
+        assert response["Metadata"] == {"revision": body.decode()}
+    sys.exit(0)
+if sys.argv[1] == "create":
+    root.create_bucket(Bucket=bucket)
+    root.put_object(Bucket=bucket, Key="hello", Body=b"hello, S3")
+    root.put_bucket_policy(Bucket=bucket, Policy=json.dumps({
+        "Version": "2012-10-17",
+        "Statement": [{
+            "Effect": "Allow",
+            "Principal": {"AWS": ["fixture-reader"]},
+            "Action": ["s3:GetObject"],
+            "Resource": ["arn:aws:s3:::test-bucket/*"],
+        }],
+    }))
+assert bucket in [item["Name"] for item in root.list_buckets()["Buckets"]]
+response = reader.get_object(Bucket=bucket, Key="hello")
+assert response["Body"].read() == b"hello, S3"
+try:
+    reader.put_object(Bucket=bucket, Key="forbidden", Body=b"no")
+except ClientError as error:
+    assert error.response["Error"]["Code"] == "AccessDenied"
+else:
+    raise AssertionError("read-only account could write an object")
diff --git a/nixos/tests/versitygw.nix b/nixos/tests/versitygw.nix
index 8cc0d6e21e98..f989ab7a7238 100644
--- a/nixos/tests/versitygw.nix
+++ b/nixos/tests/versitygw.nix
@@ -19,75 +19,9 @@ let
     }
   );
   admin = "${pkgs.versitygw}/bin/versitygw admin --access fixture-root --secret fixture-root-secret";
-  checkS3 =
-    pkgs.writers.writePython3 "versitygw-check-s3"
-      {
-        libraries = [ pkgs.python3Packages.boto3 ];
-      }
-      ''
-        import json
-        import sys
-
-        import boto3
-        from botocore.config import Config
-        from botocore.exceptions import ClientError
-
-
-        def client(access, secret):
-            return boto3.client(
-                "s3", endpoint_url="http://127.0.0.1:7070",
-                region_name="us-east-1", aws_access_key_id=access,
-                aws_secret_access_key=secret,
-                config=Config(s3={"addressing_style": "path"}),
-            )
-
-
-        root = client("fixture-root", "fixture-root-secret")
-        reader = client("fixture-reader", "fixture-reader-secret")
-        bucket = "test-bucket"
-        if sys.argv[1] == "external-storage":
-            root.create_bucket(Bucket=bucket)
-            root.put_bucket_versioning(
-                Bucket=bucket, VersioningConfiguration={"Status": "Enabled"},
-            )
-            first = root.put_object(
-                Bucket=bucket, Key="versioned", Body=b"first",
-                Metadata={"revision": "first"},
-            )["VersionId"]
-            second = root.put_object(
-                Bucket=bucket, Key="versioned", Body=b"second",
-                Metadata={"revision": "second"},
-            )["VersionId"]
-            assert first != second
-            for version, body in [(first, b"first"), (second, b"second")]:
-                response = root.get_object(
-                    Bucket=bucket, Key="versioned", VersionId=version,
-                )
-                assert response["Body"].read() == body
-                assert response["Metadata"] == {"revision": body.decode()}
-            sys.exit(0)
-        if sys.argv[1] == "create":
-            root.create_bucket(Bucket=bucket)
-            root.put_object(Bucket=bucket, Key="hello", Body=b"hello, S3")
-            root.put_bucket_policy(Bucket=bucket, Policy=json.dumps({
-                "Version": "2012-10-17",
-                "Statement": [{
-                    "Effect": "Allow",
-                    "Principal": {"AWS": ["fixture-reader"]},
-                    "Action": ["s3:GetObject"],
-                    "Resource": ["arn:aws:s3:::test-bucket/*"],
-                }],
-            }))
-        assert bucket in [item["Name"] for item in root.list_buckets()["Buckets"]]
-        response = reader.get_object(Bucket=bucket, Key="hello")
-        assert response["Body"].read() == b"hello, S3"
-        try:
-            reader.put_object(Bucket=bucket, Key="forbidden", Body=b"no")
-        except ClientError as error:
-            assert error.response["Error"]["Code"] == "AccessDenied"
-        else:
-            raise AssertionError("read-only account could write an object")
-      '';
+  checkS3 = pkgs.writers.writePython3 "versitygw-check-s3" {
+    libraries = [ pkgs.python3Packages.boto3 ];
+  } (builtins.readFile ./versitygw-check-s3.py);
 in
 {
   name = "versitygw";
