From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.debugpy: fix tests on darwin
Date: Sat, 10 Oct 2026 18:07:06 +0000
Message-ID: <572564.patch.35528fefb6d9@nixpkgs.nixlore.dev>
In-Reply-To: <572564@nixpkgs.nixlore.dev>
References: <572564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572564/commits/35528fefb6d9e7a8ce750b5f1725d7cf08d86351
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/debugpy/hardcode-lldb.patch      | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/debugpy/hardcode-lldb.patch b/pkgs/development/python-modules/debugpy/hardcode-lldb.patch
index 07c5ff8c7d03..72bc2aaabe51 100644
--- a/pkgs/development/python-modules/debugpy/hardcode-lldb.patch
+++ b/pkgs/development/python-modules/debugpy/hardcode-lldb.patch
@@ -11,3 +11,16 @@ index ba7221fe..24efc1ed 100644
          "--no-lldbinit",  # Do not automatically parse any '.lldbinit' files.
          # '--attach-pid',
          # str(pid),
+diff --git a/tests/debugpy/server/test_add_code_to_python_process.py b/tests/debugpy/server/test_add_code_to_python_process.py
+--- a/tests/debugpy/server/test_add_code_to_python_process.py
++++ b/tests/debugpy/server/test_add_code_to_python_process.py
+@@ -117,8 +117,8 @@ def test_lldb_command(acpp):
+     (cmd,), kwargs = check_call.call_args
+     assert kwargs["shell"]
+ 
+-    assert cmd.startswith("lldb --no-lldbinit --script-language Python ")
++    assert cmd.startswith("@lldb@/bin/lldb --no-lldbinit --script-language Python ")
+     assert "-o 'process attach --pid 4242'" in cmd
+     assert "-o 'command script import \"%s\"'" % (lldb_prepare,) in cmd
+     assert '-o \'load_lib_and_attach "%s" 0 "print(1)" 7\'' % (target_dll,) in cmd
+     assert "-o 'process detach'" in cmd
