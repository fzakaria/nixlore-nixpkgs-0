From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd_3_6: 3.6.12 -> 3.6.13, etcd_3_4: drop
Date: Thu, 02 Jul 2026 04:48:14 +0000
Message-ID: <537615.c4862294637@nixpkgs.nixlore.dev>
In-Reply-To: <537615@nixpkgs.nixlore.dev>
References: <537615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537615#issuecomment-4862294637
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fair to simply drop `etcd` related tests in `python-etcd` at this point (with a nice comment of course).
```patch
--- a/pkgs/development/python-modules/python-etcd/default.nix
+++ b/pkgs/development/python-modules/python-etcd/default.nix
@@ -7,7 +7,6 @@
   urllib3,
   dnspython,
   pytestCheckHook,
-  etcd_3_4,
   mock,
   pyopenssl,
 }:
@@ -35,7 +34,6 @@ buildPythonPackage {

   nativeCheckInputs = [
     pytestCheckHook
-    etcd_3_4
     mock
     pyopenssl
   ];
@@ -50,6 +48,12 @@ buildPythonPackage {
     done
   '';

+  disabledTestPaths = [
+    "src/etcd/tests/integration/test_simple.py"
+    "src/etcd/tests/integration/test_ssl.py"
+    "src/etcd/tests/test_auth.py"
+  ];
+
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # Seems to be failing because of network restrictions
     # AttributeError: Can't get local object 'TestWatch.test_watch_indexed_generator.<locals>.watch_value'
```
