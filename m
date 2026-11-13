From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulip-term: 0.7.0-unstable-2026-02-10 -> 0.7.0-unstable-2026-10-26
Date: Fri, 13 Nov 2026 03:52:50 +0000
Message-ID: <587497.patch.6f615fd10bed@nixpkgs.nixlore.dev>
In-Reply-To: <587497@nixpkgs.nixlore.dev>
References: <587497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587497/commits/6f615fd10bedd3ba4dd457a893eb953f91285525
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* remove outdated patch to fix build
* diff: https://github.com/zulip/zulip-terminal/compare/6a799870eccc00d612e25ff881d18f4ff66d92fa...dedc62d6b96a0302b3b084b0c60abc029e6066ae

Related:
  ZHF #584347
---
 pkgs/by-name/zu/zulip-term/package.nix        | 10 +++------
 .../zulip-term/pytest-executable-name.patch   | 22 -------------------
 2 files changed, 3 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/zu/zulip-term/pytest-executable-name.patch

diff --git a/pkgs/by-name/zu/zulip-term/package.nix b/pkgs/by-name/zu/zulip-term/package.nix
index 8c9437dd5c4e..e49fc16888d4 100644
--- a/pkgs/by-name/zu/zulip-term/package.nix
+++ b/pkgs/by-name/zu/zulip-term/package.nix
@@ -29,20 +29,16 @@ with py.pkgs;
 
 buildPythonApplication {
   pname = "zulip-term";
-  version = "0.7.0-unstable-2026-02-10";
+  version = "0.7.0-unstable-2026-10-26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zulip";
     repo = "zulip-terminal";
-    rev = "6a799870eccc00d612e25ff881d18f4ff66d92fa";
-    hash = "sha256-saimbccJ5iJITs/Bw97bOkGrVcko1kAl61nlxNwBrms=";
+    rev = "dedc62d6b96a0302b3b084b0c60abc029e6066ae";
+    hash = "sha256-3WeYUfLw4l8TKhLspYw6xaYqsP7CojZbMRlNp97Lex4=";
   };
 
-  patches = [
-    ./pytest-executable-name.patch
-  ];
-
   build-system = with py.pkgs; [
     setuptools
   ];
diff --git a/pkgs/by-name/zu/zulip-term/pytest-executable-name.patch b/pkgs/by-name/zu/zulip-term/pytest-executable-name.patch
deleted file mode 100644
index a816993b8c4b..000000000000
--- a/pkgs/by-name/zu/zulip-term/pytest-executable-name.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/tests/cli/test_run.py b/tests/cli/test_run.py
-index 1452cfd..0a21c09 100644
---- a/tests/cli/test_run.py
-+++ b/tests/cli/test_run.py
-@@ -240,7 +240,7 @@ def test_main_multiple_autohide_options(
- 
-     captured = capsys.readouterr()
-     lines = captured.err.strip("\n")
--    lines = lines.split("pytest: ", 1)[1]
-+    lines = lines.split("__main__.py: ", 1)[1]
-     expected = f"error: argument {options[1]}: not allowed with argument {options[0]}"
-     assert lines == expected
- 
-@@ -277,7 +277,7 @@ def test_main_multiple_notify_options(
- 
-     captured = capsys.readouterr()
-     lines = captured.err.strip("\n")
--    lines = lines.split("pytest: ", 1)[1]
-+    lines = lines.split("__main__.py: ", 1)[1]
-     expected = f"error: argument {options[1]}: not allowed with argument {options[0]}"
-     assert lines == expected
- 
