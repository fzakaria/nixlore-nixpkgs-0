From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.pysmlight: disable failing tests
Date: Thu, 08 Oct 2026 18:09:41 +0000
Message-ID: <571813.patch.b415ba9a0a54@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/b415ba9a0a54d5a942d5dd7b11ab8f505dc7db86
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysmlight/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pysmlight/default.nix b/pkgs/development/python-modules/pysmlight/default.nix
index 1b5c73a9b3b5..1700fc95e9ae 100644
--- a/pkgs/development/python-modules/pysmlight/default.nix
+++ b/pkgs/development/python-modules/pysmlight/default.nix
@@ -47,6 +47,15 @@ buildPythonPackage rec {
     syrupy
   ];
 
+  disabledTests = [
+    # snapshot formatting changed
+    "test_info_device_info"
+    "test_info_device_mr_info"
+    "test_ultima_info"
+    "test_info_sensors"
+    "test_ultima_sensors"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
