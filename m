From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] darnit: init at 0.1.1
Date: Sun, 11 Oct 2026 22:43:47 +0000
Message-ID: <572996.patch.10c837f4ee8e@nixpkgs.nixlore.dev>
In-Reply-To: <572996@nixpkgs.nixlore.dev>
References: <572996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572996/commits/10c837f4ee8ed7fbcf345162fb395563a895dd9e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/da/darnit/package.nix | 135 +++++++++++++++++++++++++++++
 1 file changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/da/darnit/package.nix

diff --git a/pkgs/by-name/da/darnit/package.nix b/pkgs/by-name/da/darnit/package.nix
new file mode 100644
index 000000000000..6c81ea3990d2
--- /dev/null
+++ b/pkgs/by-name/da/darnit/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  python3Packages,
+  gh,
+  gitMinimal,
+  gittuf,
+  zizmor,
+}:
+
+let
+  inherit (python3Packages) darnit-core;
+
+  testPlugins = [
+    "darnit-csl"
+    "darnit-example"
+    "darnit-hello"
+    "darnit-testchecks"
+  ];
+
+  buildTestPlugin =
+    pname:
+    python3Packages.buildPythonPackage {
+      inherit pname;
+      inherit (darnit-core) src;
+      version = "0.1.0";
+      pyproject = true;
+
+      sourceRoot = "${darnit-core.src.name}/packages/${pname}";
+
+      build-system = [ python3Packages.hatchling ];
+
+      dependencies = [ darnit-core ];
+    };
+in
+python3Packages.buildPythonApplication {
+  pname = "darnit";
+  inherit (darnit-core) version src;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # Expose the CLI from the meta-package so that the wrapper can see the
+  # bundled plugins
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '[project.urls]' $'[project.scripts]\ndarnit = "darnit.cli:main"\n\n[project.urls]'
+  '';
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    darnit-baseline
+    darnit-core
+    darnit-gittuf
+    darnit-reproducibility
+  ];
+
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      gh
+      gitMinimal
+      gittuf
+      zizmor
+    ])
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ]
+  ++ map buildTestPlugin testPlugins
+  ++ (with python3Packages; [
+    jsonschema
+    pytest-asyncio
+    pytestCheckHook
+    syrupy
+  ]);
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  ''
+  # Test plugins locate their framework TOML relative to the source tree
+  + lib.concatMapStrings (pname: ''
+    export PYTHONPATH="$PWD/packages/${pname}/src:$PYTHONPATH"
+  '') testPlugins;
+
+  disabledTestPaths = [
+    # Requires skills-ref, which is not packaged
+    "tests/darnit/test_skills_spec.py"
+    # Runs linters over the source tree
+    "tests/test_lint.py"
+    # Invoke the CLI through `uv run`
+    "tests/packaging/test_wheel_install_config.py"
+    "tests/test_main.py"
+  ];
+
+  disabledTests = [
+    # Invoke the CLI through `uv run`
+    "test_help_lists_harness_subcommand"
+    "test_regenerated_output_matches_prefeature_baseline"
+    # Downloads the SARIF schema
+    "test_sarif_"
+    # The mock MCP server subprocess runs with a filtered environment that
+    # drops PYTHONPATH, so it cannot import its dependencies
+    "test_arg_substitution"
+    "test_fail_when_expr_false"
+    "test_pass_evaluates_expr_over_result"
+    "test_pool_survives_captured_sys_stderr"
+    "test_progress_log_line_emitted"
+    "test_teardown_on_success_path"
+    "test_tool_side_error_produces_error_no_broken"
+    "test_tool_timeout_produces_error_marks_broken"
+    "test_trusted_publisher_absent_label_is_operator_trusted_path"
+    "test_verification_success_trust_label"
+  ];
+
+  pythonImportsCheck = [
+    "darnit"
+    "darnit_baseline"
+    "darnit_gittuf"
+    "darnit_reproducibility"
+  ];
+
+  meta = {
+    inherit (darnit-core.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      mainProgram
+      ;
+    description = "Pluggable compliance audit framework";
+  };
+}
