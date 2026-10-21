From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioimaplib: fix tests
Date: Wed, 21 Oct 2026 21:25:11 +0000
Message-ID: <577025.patch.1475beba5005@nixpkgs.nixlore.dev>
In-Reply-To: <577025@nixpkgs.nixlore.dev>
References: <577025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577025/commits/1475beba500552ed7bf7a79d4023efcc78a4778e
X-GitHub-Login: joshperry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1762f3a07eb162c41da6c4217bdc566bd63fe6a7)
---
 .../python-modules/aioimaplib/default.nix     |  2 ++
 .../aioimaplib/python3.14.7-compat.patch      | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioimaplib/python3.14.7-compat.patch

diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
index f26dc63ec141..01ef17875f88 100644
--- a/pkgs/development/python-modules/aioimaplib/default.nix
+++ b/pkgs/development/python-modules/aioimaplib/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
   patches = [
     # https://github.com/iroco-co/aioimaplib/issues/125
     ./event-loop.patch
+    # https://github.com/iroco-co/aioimaplib/pull/138
+    ./python3.14.7-compat.patch
   ];
 
   build-system = [ poetry-core ];
diff --git a/pkgs/development/python-modules/aioimaplib/python3.14.7-compat.patch b/pkgs/development/python-modules/aioimaplib/python3.14.7-compat.patch
new file mode 100644
index 000000000000..2b4894e1ff47
--- /dev/null
+++ b/pkgs/development/python-modules/aioimaplib/python3.14.7-compat.patch
@@ -0,0 +1,22 @@
+diff --git a/tests/test_imapserver_imaplib.py b/tests/test_imapserver_imaplib.py
+index d4f1199..79a4d32 100644
+--- a/tests/test_imapserver_imaplib.py
++++ b/tests/test_imapserver_imaplib.py
+@@ -260,7 +260,7 @@ async def test_store(with_server):
+     imap_client = await login_user('user', 'pass', select=True)
+ 
+     result, data = await asyncio.wait_for(
+-        asyncio.get_running_loop().run_in_executor(None, functools.partial(imap_client.uid, 'store', '1', '+FLAGS.SILENT (\Seen \Answered)')), 1)
++        asyncio.get_running_loop().run_in_executor(None, functools.partial(imap_client.uid, 'store', '1', '+FLAGS.SILENT', '(\Seen \Answered)')), 1)
+     assert 'OK' == result
+ 
+     result, data = await asyncio.wait_for(
+@@ -283,7 +283,7 @@ async def test_store_and_search_by_keyword(with_server):
+     assert [b''] == data
+ 
+     result, data = await asyncio.wait_for(
+-        asyncio.get_running_loop().run_in_executor(None, functools.partial(imap_client.uid, 'store', '1', '+FLAGS (FOO)')), 1)
++        asyncio.get_running_loop().run_in_executor(None, functools.partial(imap_client.uid, 'store', '1', '+FLAGS', '(FOO)')), 1)
+     assert 'OK' == result
+ 
+     result, data = await asyncio.wait_for(
