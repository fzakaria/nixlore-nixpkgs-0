From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/40] python3Packages.swift: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:32:06 +0000
Message-ID: <549305.patch.65bbaeec7455@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/65bbaeec7455d8a5e83387d1288223b4f37a662b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swift/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/swift/default.nix b/pkgs/development/python-modules/swift/default.nix
index 6a3ad1b1a835..878d86342bfd 100644
--- a/pkgs/development/python-modules/swift/default.nix
+++ b/pkgs/development/python-modules/swift/default.nix
@@ -17,7 +17,7 @@
   requests,
   setuptools,
   six,
-  stestr,
+  stestrCheckHook,
   swiftclient,
   xattr,
 }:
@@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
     boto3
     libredirect.hook
     mock
-    stestr
+    stestrCheckHook
     swiftclient
   ];
 
@@ -66,13 +66,11 @@ buildPythonPackage (finalAttrs: {
   # a lot of tests currently fail while establishing a connection
   doCheck = false;
 
-  checkPhase = ''
+  preCheck = ''
     echo "nameserver 127.0.0.1" > resolv.conf
     export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
 
     export SWIFT_TEST_CONFIG_FILE=test/sample.conf
-
-    stestr run
   '';
 
   pythonImportsCheck = [ "swift" ];
