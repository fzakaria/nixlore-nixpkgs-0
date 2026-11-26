From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.humanbound: init at 2.15.0
Date: Thu, 26 Nov 2026 10:50:05 +0000
Message-ID: <593554.patch.f4cd7df308c2@nixpkgs.nixlore.dev>
In-Reply-To: <593554@nixpkgs.nixlore.dev>
References: <593554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593554/commits/f4cd7df308c252d303b11df8d0417bcae51234b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open-source adversarial testing engine

https://github.com/humanbound/humanbound
---
 pkgs/by-name/hu/humanbound/package.nix        |  10 ++
 .../python-modules/humanbound/default.nix     | 133 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 145 insertions(+)
 create mode 100644 pkgs/by-name/hu/humanbound/package.nix
 create mode 100644 pkgs/development/python-modules/humanbound/default.nix

diff --git a/pkgs/by-name/hu/humanbound/package.nix b/pkgs/by-name/hu/humanbound/package.nix
new file mode 100644
index 000000000000..628fc610717f
--- /dev/null
+++ b/pkgs/by-name/hu/humanbound/package.nix
@@ -0,0 +1,10 @@
+{ python3Packages }:
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # humanbound is incompatible with mcp v2
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.toPythonApplication pythonPackages.humanbound
diff --git a/pkgs/development/python-modules/humanbound/default.nix b/pkgs/development/python-modules/humanbound/default.nix
new file mode 100644
index 000000000000..fbd32206d3f2
--- /dev/null
+++ b/pkgs/development/python-modules/humanbound/default.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  anthropic,
+  buildPythonPackage,
+  certifi,
+  click,
+  fetchFromGitHub,
+  google-generativeai,
+  httpx,
+  humanbound-firewall,
+  mcp,
+  nix-update-script,
+  openai,
+  pathspec,
+  posthog,
+  pydantic,
+  pyperclip,
+  pytest-cov-stub,
+  pytest-timeout,
+  pytestCheckHook,
+  pyyaml,
+  requests,
+  rich,
+  scikit-learn,
+  setuptools,
+  starlette,
+  torch,
+  uvicorn,
+  websockets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "humanbound";
+  version = "2.15.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "humanbound";
+    repo = "humanbound";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EqoZfxHhIUFQcDGlA4rSx3vsChBZ8q09FgSHSdso0Vw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    certifi
+    click
+    httpx
+    pathspec
+    posthog
+    pydantic
+    pyperclip
+    pyyaml
+    requests
+    rich
+    starlette
+    uvicorn
+  ];
+
+  optional-dependencies = {
+    engine = [
+      anthropic
+      google-generativeai
+      httpx
+      openai
+      websockets
+    ];
+    firewall = [
+      humanbound-firewall
+      scikit-learn
+      torch
+    ];
+    mcp = [ mcp ];
+  };
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-timeout
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  preCheck = ''
+    export PATH="$PATH:$out/bin";
+  '';
+
+  disabledTests = [
+    # Arena subcommands require Docker
+    "test_help_exits_zero"
+    "test_help_examples_work"
+    "test_without_docker_on_path_fails_fast"
+    "test_run_refused_by_the_container_baseline"
+    "test_check_without_docker_exits_2"
+    "test_serve_warns_on_non_loopback"
+    "test_untrusted_agent_confirmation_shows_details"
+    "test_pull_refuses_a_local_build_under_the_published_tag"
+    "test_run_refuses_a_stale_published_tag"
+    # Output format changes in 2.15.0
+    "test_create_success"
+    "test_no_auth_routes_to_local"
+    "test_fire_and_return"
+    "test_show_prints_model_info"
+    "test_insights_section_says_insights_not_findings"
+    "test_open_findings_labeled_as_project_level"
+    "test_truncation_is_explicit"
+    "test_points_to_full_report"
+    "test_no_truncation_note_when_three_or_fewer"
+    "test_logged_in_without_project_is_told_to_select_one"
+    "test_upload_subcommand_is_reachable"
+    "test_current_org"
+    "test_subscription_features_and_quota_readable"
+    "test_coverage_names_are_printed_as_text"
+    "test_dimensions_and_findings_from_platform"
+    "test_local_posture_says_no_project_selected"
+    "test_current_shows_project_id"
+    "test_non_arena_target_rejected"
+  ];
+
+  pythonImportsCheck = [ "humanbound" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open-source adversarial testing engine";
+    homepage = "https://github.com/humanbound/humanbound";
+    changelog = "https://github.com/humanbound/humanbound/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "hb";
+    broken = lib.versionAtLeast mcp.version "2";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b4e1f971f79..c0b2f7200671 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8231,6 +8231,8 @@ self: super: with self; {
 
   human-readable = callPackage ../development/python-modules/human-readable { };
 
+  humanbound = callPackage ../development/python-modules/humanbound { };
+
   humanbound-firewall = callPackage ../development/python-modules/humanbound-firewall { };
 
   humanfriendly = callPackage ../development/python-modules/humanfriendly { };
