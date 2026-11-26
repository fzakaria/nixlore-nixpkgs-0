From: "Robin Rittsteiger" <robinrittsteiger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/versitygw: document writable external storage
Date: Thu, 26 Nov 2026 21:53:59 +0000
Message-ID: <593874.patch.1b8cfa685c30@nixpkgs.nixlore.dev>
In-Reply-To: <593874@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874/commits/1b8cfa685c300687b5a1914525b79fd9928a4321
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-sol)
---
 nixos/doc/manual/redirects.json               |  3 ++
 .../modules/services/web-servers/versitygw.md | 34 +++++++++++++++-
 nixos/tests/versitygw.nix                     | 40 ++++++++++++++++++-
 3 files changed, 74 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index c4a733a420c8..46b3b681f8c2 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1539,6 +1539,9 @@
   "module-services-versitygw": [
     "index.html#module-services-versitygw"
   ],
+  "module-services-versitygw-external-storage": [
+    "index.html#module-services-versitygw-external-storage"
+  ],
   "module-services-wanderer": [
     "index.html#module-services-wanderer"
   ],
diff --git a/nixos/modules/services/web-servers/versitygw.md b/nixos/modules/services/web-servers/versitygw.md
index c17b15f86df1..3d038946f048 100644
--- a/nixos/modules/services/web-servers/versitygw.md
+++ b/nixos/modules/services/web-servers/versitygw.md
@@ -60,4 +60,36 @@ When this option is set, runtime account changes are replaced on restart.
 Manage buckets and policies through the upstream administration CLI or an S3
 client. This module does not reconcile or delete buckets, objects or policies.
 Objects remain ordinary files below [](#opt-services.versitygw.rootDirectory),
-so backup both that directory and the IAM state directory.
+so back up both that directory and the IAM state directory.
+
+## External metadata and version storage {#module-services-versitygw-external-storage}
+
+The POSIX backend can use `VGW_META_SIDECAR` for sidecar metadata and
+`VGW_VERSIONING_DIR` for non-current object versions. Both directories must
+already exist outside the object root and be writable by the service user.
+The service uses `ProtectSystem=strict`, so filesystem ownership alone is not
+enough: also add these paths to `ReadWritePaths`. For the default service user:
+
+```nix
+{
+  services.versitygw.settings = {
+    VGW_META_SIDECAR = "/srv/s3-metadata";
+    VGW_VERSIONING_DIR = "/srv/s3-versions";
+  };
+  systemd.tmpfiles.rules = [
+    "d /srv/s3-metadata 0750 versitygw versitygw -"
+    "d /srv/s3-versions 0750 versitygw versitygw -"
+  ];
+  systemd.services.versitygw.serviceConfig.ReadWritePaths = [
+    "/srv/s3-metadata"
+    "/srv/s3-versions"
+  ];
+}
+```
+
+This extends the module's writable paths without disabling its filesystem
+sandbox. Adapt the directory ownership when using a custom service user or
+group. Use absolute paths; avoid sidecar paths sharing the object root's string
+prefix, which upstream also rejects. Back up these directories together with
+the object and IAM stores. Setting `VGW_VERSIONING_DIR` enables versioning
+support, but each bucket still needs versioning enabled through the S3 API.
diff --git a/nixos/tests/versitygw.nix b/nixos/tests/versitygw.nix
index 61508a44756a..6098ca7dbdb0 100644
--- a/nixos/tests/versitygw.nix
+++ b/nixos/tests/versitygw.nix
@@ -44,6 +44,27 @@ let
         root = client("fixture-root", "fixture-root-secret")
         reader = client("fixture-reader", "fixture-reader-secret")
         bucket = "test-bucket"
+        if sys.argv[1] == "external-storage":
+            root.create_bucket(Bucket=bucket)
+            root.put_bucket_versioning(
+                Bucket=bucket, VersioningConfiguration={"Status": "Enabled"},
+            )
+            first = root.put_object(
+                Bucket=bucket, Key="versioned", Body=b"first",
+                Metadata={"revision": "first"},
+            )["VersionId"]
+            second = root.put_object(
+                Bucket=bucket, Key="versioned", Body=b"second",
+                Metadata={"revision": "second"},
+            )["VersionId"]
+            assert first != second
+            for version, body in [(first, b"first"), (second, b"second")]:
+                response = root.get_object(
+                    Bucket=bucket, Key="versioned", VersionId=version,
+                )
+                assert response["Body"].read() == body
+                assert response["Metadata"] == {"revision": body.decode()}
+            sys.exit(0)
         if sys.argv[1] == "create":
             root.create_bucket(Bucket=bucket)
             root.put_object(Bucket=bucket, Key="hello", Body=b"hello, S3")
@@ -97,22 +118,37 @@ in
       enable = true;
       rootDirectory = "/srv/versitygw";
       environmentFile = "/run/versitygw-test/root.env";
-      settings.VGW_PORT = "127.0.0.1:7070";
+      settings = {
+        VGW_PORT = "127.0.0.1:7070";
+        VGW_META_SIDECAR = "/srv/s3-metadata";
+        VGW_VERSIONING_DIR = "/srv/s3-versions";
+      };
     };
     systemd.tmpfiles.rules = [
       "d /run/versitygw-test 0700 root root -"
       "C /run/versitygw-test/root.env 0600 root root - ${rootEnvironment}"
+      "d /srv/s3-metadata 0750 versitygw versitygw -"
+      "d /srv/s3-versions 0750 versitygw versitygw -"
+    ];
+    systemd.services.versitygw.serviceConfig.ReadWritePaths = [
+      "/srv/s3-metadata"
+      "/srv/s3-versions"
     ];
   };
 
   testScript = ''
     start_all()
     unseeded.wait_for_unit("versitygw.service")
-    unseeded.wait_for_open_port(7070)
+    unseeded.wait_for_open_port(7070, timeout=60)
     unseeded.succeed("test -d /var/lib/versitygw/iam")
     machine.wait_for_unit("versitygw.service")
     machine.wait_for_open_port(7070)
 
+    with subtest("external sidecar metadata and version storage"):
+        unseeded.succeed("${checkS3} external-storage")
+        unseeded.succeed("test -n \"$(find /srv/s3-metadata -type f -print -quit)\"")
+        unseeded.succeed("test -n \"$(find /srv/s3-versions -type f -print -quit)\"")
+
     with subtest("runtime credentials, IAM seeding and S3 access"):
         machine.fail("runuser -u versitygw -- test -r /run/versitygw-test/users.json")
         assert machine.succeed("stat -c '%U:%G:%a' /var/lib/versitygw/iam/users.json").strip() == "versitygw:versitygw:600"
