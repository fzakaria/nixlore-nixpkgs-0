From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.llm-tools-sqlite: fix test
Date: Sat, 11 Jul 2026 07:35:54 +0000
Message-ID: <540655.patch.915363b7aa0e@nixpkgs.nixlore.dev>
In-Reply-To: <540655@nixpkgs.nixlore.dev>
References: <540655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540655/commits/915363b7aa0e8e4bea852fef44ff5a697d58db5f
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-tools-sqlite/default.nix     |  4 ++++
 .../python-modules/llm-tools-sqlite/fix-test.patch  | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-tools-sqlite/fix-test.patch

diff --git a/pkgs/development/python-modules/llm-tools-sqlite/default.nix b/pkgs/development/python-modules/llm-tools-sqlite/default.nix
index 494c4c5994e5..94d623124cc8 100644
--- a/pkgs/development/python-modules/llm-tools-sqlite/default.nix
+++ b/pkgs/development/python-modules/llm-tools-sqlite/default.nix
@@ -22,6 +22,10 @@ buildPythonPackage rec {
     hash = "sha256-VAmK4cXzZWTWCU92TwMdhNJPvYPZ88t5BZe8vo60SZY=";
   };
 
+  patches = [
+    ./fix-test.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [ llm ];
diff --git a/pkgs/development/python-modules/llm-tools-sqlite/fix-test.patch b/pkgs/development/python-modules/llm-tools-sqlite/fix-test.patch
new file mode 100644
index 000000000000..802b73d8583e
--- /dev/null
+++ b/pkgs/development/python-modules/llm-tools-sqlite/fix-test.patch
@@ -0,0 +1,13 @@
+diff --git a/tests/test_llm_tools_sqlite.py b/tests/test_llm_tools_sqlite.py
+index a676007..4d653b6 100644
+--- a/tests/test_llm_tools_sqlite.py
++++ b/tests/test_llm_tools_sqlite.py
+@@ -47,7 +47,7 @@ def test_tool(monkeypatch, tmpdir):
+         {"name": "SQLite_query", "output": '[{"n": 3}]', "tool_call_id": None},
+         {
+             "name": "SQLite_schema",
+-            "output": "CREATE TABLE [pelicans] (\n   [name] TEXT\n);",
++            "output": "CREATE TABLE \"pelicans\" (\n   \"name\" TEXT\n);",
+             "tool_call_id": None,
+         },
+         {
