From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioimaplib: 2.0.1 -> 2.0.3
Date: Wed, 28 Oct 2026 04:53:47 +0000
Message-ID: <579925.patch.c90b2e101c5b@nixpkgs.nixlore.dev>
In-Reply-To: <579925@nixpkgs.nixlore.dev>
References: <579925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579925/commits/c90b2e101c5b7f43176b862f3d09cd0d454a85c5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iroco-co/aioimaplib/compare/2.0.1...2.0.3

Changelog: https://github.com/iroco-co/aioimaplib/blob/2.0.3/CHANGES.rst
---
 .../python-modules/aioimaplib/default.nix     |  6 ++---
 .../aioimaplib/python3.14.7-compat.patch      | 22 -------------------
 2 files changed, 2 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aioimaplib/python3.14.7-compat.patch

diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
index 886fb94b0bc2..a2e805812b6b 100644
--- a/pkgs/development/python-modules/aioimaplib/default.nix
+++ b/pkgs/development/python-modules/aioimaplib/default.nix
@@ -14,21 +14,19 @@
 
 buildPythonPackage rec {
   pname = "aioimaplib";
-  version = "2.0.1";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iroco-co";
     repo = "aioimaplib";
     tag = version;
-    hash = "sha256-njzSpKPis033eLoRKXL538ljyMOB43chslio1wodrKU=";
+    hash = "sha256-amEY44mW5EFDMTwfC7+ut28CeWTdEEMzZ/aX3k+IF7g=";
   };
 
   patches = [
     # https://github.com/iroco-co/aioimaplib/issues/125
     ./event-loop.patch
-    # https://github.com/iroco-co/aioimaplib/pull/138
-    ./python3.14.7-compat.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/aioimaplib/python3.14.7-compat.patch b/pkgs/development/python-modules/aioimaplib/python3.14.7-compat.patch
deleted file mode 100644
index 2b4894e1ff47..000000000000
--- a/pkgs/development/python-modules/aioimaplib/python3.14.7-compat.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/tests/test_imapserver_imaplib.py b/tests/test_imapserver_imaplib.py
-index d4f1199..79a4d32 100644
---- a/tests/test_imapserver_imaplib.py
-+++ b/tests/test_imapserver_imaplib.py
-@@ -260,7 +260,7 @@ async def test_store(with_server):
-     imap_client = await login_user('user', 'pass', select=True)
- 
-     result, data = await asyncio.wait_for(
--        asyncio.get_running_loop().run_in_executor(None, functools.partial(imap_client.uid, 'store', '1', '+FLAGS.SILENT (\Seen \Answered)')), 1)
-+        asyncio.get_running_loop().run_in_executor(None, functools.partial(imap_client.uid, 'store', '1', '+FLAGS.SILENT', '(\Seen \Answered)')), 1)
-     assert 'OK' == result
- 
-     result, data = await asyncio.wait_for(
-@@ -283,7 +283,7 @@ async def test_store_and_search_by_keyword(with_server):
-     assert [b''] == data
- 
-     result, data = await asyncio.wait_for(
--        asyncio.get_running_loop().run_in_executor(None, functools.partial(imap_client.uid, 'store', '1', '+FLAGS (FOO)')), 1)
-+        asyncio.get_running_loop().run_in_executor(None, functools.partial(imap_client.uid, 'store', '1', '+FLAGS', '(FOO)')), 1)
-     assert 'OK' == result
- 
-     result, data = await asyncio.wait_for(
