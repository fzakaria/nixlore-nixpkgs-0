From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ggshield: move to `pkgs/by-name`
Date: Sun, 09 Nov 2025 16:16:53 +0000
Message-ID: <460093.patch.7660b3d5b6d8@nixpkgs.nixlore.dev>
In-Reply-To: <460093@nixpkgs.nixlore.dev>
References: <460093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460093/commits/7660b3d5b6d8a801adfb2623ee42e37ae9a256ca
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggshield/package.nix     | 92 ++++++++++++++++++++++++
 pkgs/tools/security/ggshield/default.nix | 92 ------------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 92 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/gg/ggshield/package.nix
 delete mode 100644 pkgs/tools/security/ggshield/default.nix

diff --git a/pkgs/by-name/gg/ggshield/package.nix b/pkgs/by-name/gg/ggshield/package.nix
new file mode 100644
index 000000000000..1fb187fe69bb
--- /dev/null
+++ b/pkgs/by-name/gg/ggshield/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  fetchFromGitHub,
+  git,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "ggshield";
+  version = "1.44.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "GitGuardian";
+    repo = "ggshield";
+    tag = "v${version}";
+    hash = "sha256-PHCrUzZmpjZMAfKinBYahhwQFjByaIQ/2udSqoGMmdU=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = with python3.pkgs; [ pdm-backend ];
+
+  dependencies = with python3.pkgs; [
+    charset-normalizer
+    click
+    cryptography
+    marshmallow
+    marshmallow-dataclass
+    oauthlib
+    platformdirs
+    pygitguardian
+    pyjwt
+    python-dotenv
+    pyyaml
+    requests
+    rich
+    truststore
+    typing-extensions
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    git
+  ]
+  ++ (with python3.pkgs; [
+    jsonschema
+    pyfakefs
+    pytest-factoryboy
+    pytest-mock
+    pytest-voluptuous
+    pytestCheckHook
+    syrupy
+    vcrpy
+  ]);
+
+  pythonImportsCheck = [ "ggshield" ];
+
+  disabledTestPaths = [
+    # Don't run functional tests
+    "tests/functional/"
+    "tests/unit/cmd/honeytoken"
+    "tests/unit/cmd/scan/"
+    "tests/test_factories.py"
+  ];
+
+  disabledTests = [
+    # No TLS certificate, no .git folder, etc.
+    "test_cache_catches"
+    "test_is_git_dir"
+    "test_is_valid_git_commit_ref"
+    "test_check_git_dir"
+    "test_does_not_fail_if_cache"
+    # Encoding issues
+    "test_create_files_from_paths"
+    "test_file_decode_content"
+    "test_file_is_longer_than_does_not_read_utf8_file"
+    "test_file_is_longer_using_8bit_codec"
+    "test_generate_files_from_paths"
+    # Nixpkgs issue
+    "test_get_file_sha_in_ref"
+  ];
+
+  meta = {
+    description = "Tool to find and fix various types of hardcoded secrets and infrastructure-as-code misconfigurations";
+    homepage = "https://github.com/GitGuardian/ggshield";
+    changelog = "https://github.com/GitGuardian/ggshield/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "ggshield";
+  };
+}
diff --git a/pkgs/tools/security/ggshield/default.nix b/pkgs/tools/security/ggshield/default.nix
deleted file mode 100644
index 1fb187fe69bb..000000000000
--- a/pkgs/tools/security/ggshield/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  git,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "ggshield";
-  version = "1.44.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "GitGuardian";
-    repo = "ggshield";
-    tag = "v${version}";
-    hash = "sha256-PHCrUzZmpjZMAfKinBYahhwQFjByaIQ/2udSqoGMmdU=";
-  };
-
-  pythonRelaxDeps = true;
-
-  build-system = with python3.pkgs; [ pdm-backend ];
-
-  dependencies = with python3.pkgs; [
-    charset-normalizer
-    click
-    cryptography
-    marshmallow
-    marshmallow-dataclass
-    oauthlib
-    platformdirs
-    pygitguardian
-    pyjwt
-    python-dotenv
-    pyyaml
-    requests
-    rich
-    truststore
-    typing-extensions
-    urllib3
-  ];
-
-  nativeCheckInputs = [
-    git
-  ]
-  ++ (with python3.pkgs; [
-    jsonschema
-    pyfakefs
-    pytest-factoryboy
-    pytest-mock
-    pytest-voluptuous
-    pytestCheckHook
-    syrupy
-    vcrpy
-  ]);
-
-  pythonImportsCheck = [ "ggshield" ];
-
-  disabledTestPaths = [
-    # Don't run functional tests
-    "tests/functional/"
-    "tests/unit/cmd/honeytoken"
-    "tests/unit/cmd/scan/"
-    "tests/test_factories.py"
-  ];
-
-  disabledTests = [
-    # No TLS certificate, no .git folder, etc.
-    "test_cache_catches"
-    "test_is_git_dir"
-    "test_is_valid_git_commit_ref"
-    "test_check_git_dir"
-    "test_does_not_fail_if_cache"
-    # Encoding issues
-    "test_create_files_from_paths"
-    "test_file_decode_content"
-    "test_file_is_longer_than_does_not_read_utf8_file"
-    "test_file_is_longer_using_8bit_codec"
-    "test_generate_files_from_paths"
-    # Nixpkgs issue
-    "test_get_file_sha_in_ref"
-  ];
-
-  meta = {
-    description = "Tool to find and fix various types of hardcoded secrets and infrastructure-as-code misconfigurations";
-    homepage = "https://github.com/GitGuardian/ggshield";
-    changelog = "https://github.com/GitGuardian/ggshield/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "ggshield";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da478d44ac62..2754ead6e806 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2779,8 +2779,6 @@ with pkgs;
 
   gawkInteractive = gawk.override { interactive = true; };
 
-  ggshield = callPackage ../tools/security/ggshield { };
-
   gibberish-detector = with python3Packages; toPythonApplication gibberish-detector;
 
   gitlab-ee = callPackage ../by-name/gi/gitlab/package.nix {
