From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] sqlit-tui: init at 1.0.1
Date: Sat, 29 Nov 2025 13:02:05 +0000
Message-ID: <466258.patch.c6b1a63a10c2@nixpkgs.nixlore.dev>
In-Reply-To: <466258@nixpkgs.nixlore.dev>
References: <466258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466258/commits/c6b1a63a10c2b691ff282f3901aaf413838f097a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlit-tui/package.nix | 67 +++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqlit-tui/package.nix

diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
new file mode 100644
index 000000000000..eee59fbfce9e
--- /dev/null
+++ b/pkgs/by-name/sq/sqlit-tui/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "sqlit-tui";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Maxteabag";
+    repo = "sqlit";
+    tag = "v${version}";
+    hash = "sha256-O2/kbKXSjsdSrTFnnNwif2IfV0HG4IPYLrD1eznuhuo=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+    uv-build
+  ];
+
+  dependencies = with python3Packages; [
+    duckdb
+    keyring
+    mariadb
+    mysql-connector
+    oracledb
+    paramiko
+    psycopg2
+    pyodbc
+    pyperclip
+    sshtunnel
+    textual
+  ];
+
+  pythonRelaxDeps = [
+    "paramiko"
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-asyncio
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [
+    "sqlit"
+  ];
+
+  disabledTests = [
+    # UI tests fail in the sandbox
+    "tests/ui/"
+    "test_installer_cancel_terminates_process" # timeout error
+  ];
+
+  meta = {
+    description = "Lightweight TUI for SQL Server, PostgreSQL, MySQL, SQLite, and more";
+    homepage = "https://github.com/Maxteabag/sqlit";
+    changelog = "https://github.com/Maxteabag/sqlit/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gaelj ];
+    mainProgram = "sqlit";
+  };
+}
