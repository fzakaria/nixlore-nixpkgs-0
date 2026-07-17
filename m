From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] sqlitebiter: init at 0.36.3
Date: Fri, 17 Jul 2026 10:48:38 +0000
Message-ID: <542909.patch.b230f9d60389@nixpkgs.nixlore.dev>
In-Reply-To: <542909@nixpkgs.nixlore.dev>
References: <542909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542909/commits/b230f9d603894f3cb0cc9d8035d80d1b171b1d3f
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode <opencode/deepseek-v4-flash-free>
---
 pkgs/by-name/sq/sqlitebiter/package.nix | 78 +++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqlitebiter/package.nix

diff --git a/pkgs/by-name/sq/sqlitebiter/package.nix b/pkgs/by-name/sq/sqlitebiter/package.nix
new file mode 100644
index 000000000000..a1387dbca4c4
--- /dev/null
+++ b/pkgs/by-name/sq/sqlitebiter/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "sqlitebiter";
+  version = "0.36.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thombashi";
+    repo = "sqlitebiter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u/CDQP66r10c2fwIhaam9aBrz1BC7g+g9IjlZ70qsrE=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements/requirements.txt \
+      --replace-fail "path>=13,<17" "path>=13"
+    substituteInPlace sqlitebiter/__main__.py \
+      --replace-fail ".isfile()" ".is_file()" \
+      --replace-fail ".isdir()" ".is_dir()"
+    substituteInPlace sqlitebiter/converter/_file.py \
+      --replace-fail ".isfile()" ".is_file()" \
+      --replace-fail "file_path.ext" "file_path.suffix"
+
+    # Remove pytest plugin options that require pytest-discord/pytest-md-report
+    substituteInPlace pyproject.toml \
+      --replace-fail "md_report = true" "" \
+      --replace-fail "md_report_verbose = 0" "" \
+      --replace-fail "md_report_color = \"auto\"" "" \
+      --replace-fail "discord_verbose = 1" ""
+  '';
+
+  pythonRelaxDeps = [ "typepy" ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies =
+    with python3Packages;
+    [
+      appconfigpy
+      click
+      envinfopy
+      loguru
+      msgfy
+      nbformat
+      path
+      pathvalidate
+      pytablereader
+      retryrequests
+      simplesqlite
+      tcolorpy
+      typepy
+    ]
+    ++ pytablereader.optional-dependencies.excel
+    ++ pytablereader.optional-dependencies.md;
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytablewriter
+    responses
+    sqliteschema
+    xlsxwriter
+  ];
+
+  pythonImportsCheck = [ "sqlitebiter" ];
+
+  meta = {
+    description = "CLI tool to convert various data formats to SQLite database files";
+    homepage = "https://github.com/thombashi/sqlitebiter";
+    changelog = "https://github.com/thombashi/sqlitebiter/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+})
