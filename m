From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aioboto3: skip flaky tests on darwin
Date: Sun, 01 Feb 2026 21:55:14 +0000
Message-ID: <486052.patch.22301607a0f9@nixpkgs.nixlore.dev>
In-Reply-To: <486052@nixpkgs.nixlore.dev>
References: <486052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486052/commits/22301607a0f97bf1fe8e58875a29931b85f247df
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioboto3/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/aioboto3/default.nix b/pkgs/development/python-modules/aioboto3/default.nix
index fd1422b8fbb9..38aa46b44f53 100644
--- a/pkgs/development/python-modules/aioboto3/default.nix
+++ b/pkgs/development/python-modules/aioboto3/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -67,6 +68,13 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     "test_patches"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Flaky: PermissionError: [Errno 13] Permission denied: '/tmp/somefile'
+    "test_s3_copy"
+    "test_s3_copy_multipart"
+    "test_s3_download_file_404"
+    "test_s3_upload_file"
   ];
 
   pythonImportsCheck = [ "aioboto3" ];
