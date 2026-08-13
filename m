From: "Victor Hooi" <victorhooi@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlit-tui: add missing pytz dependency, fix UI test exclusion
Date: Thu, 13 Aug 2026 11:42:49 +0000
Message-ID: <552261.patch.668a64fa3a04@nixpkgs.nixlore.dev>
In-Reply-To: <552261@nixpkgs.nixlore.dev>
References: <552261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552261/commits/668a64fa3a0453eecb376838665aa815991d4ac7
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes two checkPhase failures (observed on aarch64-darwin):

- test_timezone_aware_datetime: duckdb imports pytz lazily when
  converting timezone-aware datetimes, and pytz was not declared.
  Added to dependencies rather than nativeCheckInputs because the
  same lazy import fires at runtime on any tz-aware duckdb result.
- tests/ui/.../test_yank_to_line_end_y_dollar: the "tests/ui/"
  entry in disabledTests never matches — disabledTests feeds
  pytest -k, a name expression, and a path is not a test name — so
  the UI suite ran anyway ("UI tests fail in the sandbox" per the
  existing comment) and a 0.15 s timer-based test races widget
  teardown. Moved to disabledTestPaths, which deselects the path
  as intended.

With both: 1488 passed, 693 skipped, 0 failed (was 2 failed), and
the UI suite is excluded at collection (checkPhase 69 s vs 178 s).

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/sq/sqlit-tui/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
index 4e44a1ecb7e4..92d21228813a 100644
--- a/pkgs/by-name/sq/sqlit-tui/package.nix
+++ b/pkgs/by-name/sq/sqlit-tui/package.nix
@@ -35,6 +35,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     psycopg2
     pyodbc
     pyperclip
+    pytz
     sqlparse
     sshtunnel
     textual
@@ -52,8 +53,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "sqlit" ];
 
-  disabledTests = [
+  disabledTestPaths = [
     "tests/ui/" # UI tests fail in the sandbox
+  ];
+
+  disabledTests = [
     "test_installer_cancel_terminates_process" # timeout error
     "test_detect_strategy_pip_user_fallback" # AssertionError: assert 'externally-managed' == 'pip-user'
   ];
