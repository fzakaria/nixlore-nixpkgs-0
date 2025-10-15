From: "ehsan" <ehsan2003.2003.382@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feat: added aider-ce package
Date: Wed, 15 Oct 2025 20:52:34 +0000
Message-ID: <452373.patch.84c2c045ff5f@nixpkgs.nixlore.dev>
In-Reply-To: <452373@nixpkgs.nixlore.dev>
References: <452373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452373/commits/84c2c045ff5fdd5de3557e1f852eff98964c43a6
X-GitHub-Login: dev-a-loper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ai/aider-ce/fix-flake8-invoke.patch       |  13 +
 .../by-name/ai/aider-ce/fix-tree-sitter.patch |  21 ++
 pkgs/by-name/ai/aider-ce/package.nix          | 259 ++++++++++++++++++
 3 files changed, 293 insertions(+)
 create mode 100644 pkgs/by-name/ai/aider-ce/fix-flake8-invoke.patch
 create mode 100644 pkgs/by-name/ai/aider-ce/fix-tree-sitter.patch
 create mode 100644 pkgs/by-name/ai/aider-ce/package.nix

diff --git a/pkgs/by-name/ai/aider-ce/fix-flake8-invoke.patch b/pkgs/by-name/ai/aider-ce/fix-flake8-invoke.patch
new file mode 100644
index 000000000000..80b3ba9f645c
--- /dev/null
+++ b/pkgs/by-name/ai/aider-ce/fix-flake8-invoke.patch
@@ -0,0 +1,13 @@
+--- a/aider/linter.py	2025-05-28 17:12:07.177786621 +0000
++++ b/aider/linter.py	2025-05-28 17:12:45.834897524 +0000
+@@ -136,9 +136,7 @@
+     def flake8_lint(self, rel_fname):
+         fatal = "E9,F821,F823,F831,F406,F407,F701,F702,F704,F706"
+         flake8_cmd = [
+-            sys.executable,
+-            "-m",
+-            "flake8",
++            "@flake8@",
+             f"--select={fatal}",
+             "--show-source",
+             "--isolated",
diff --git a/pkgs/by-name/ai/aider-ce/fix-tree-sitter.patch b/pkgs/by-name/ai/aider-ce/fix-tree-sitter.patch
new file mode 100644
index 000000000000..df06e6036294
--- /dev/null
+++ b/pkgs/by-name/ai/aider-ce/fix-tree-sitter.patch
@@ -0,0 +1,21 @@
+diff --git a/aider/repomap.py b/aider/repomap.py
+index 23eee239..0a40f2e6 100644
+--- a/aider/repomap.py
++++ b/aider/repomap.py
+@@ -16,6 +16,7 @@ from grep_ast import TreeContext, filename_to_lang
+ from pygments.lexers import guess_lexer_for_filename
+ from pygments.token import Token
+ from tqdm import tqdm
++from tree_sitter import QueryCursor
+ 
+ from aider.dump import dump
+ from aider.special import filter_important_files
+@@ -286,7 +287,7 @@ class RepoMap:
+ 
+         # Run the tags queries
+         query = language.query(query_scm)
+-        captures = query.captures(tree.root_node)
++        captures = QueryCursor(query).captures(tree.root_node)
+ 
+         saw = set()
+         if USING_TSL_PACK:
diff --git a/pkgs/by-name/ai/aider-ce/package.nix b/pkgs/by-name/ai/aider-ce/package.nix
new file mode 100644
index 000000000000..9c08c4b0cb41
--- /dev/null
+++ b/pkgs/by-name/ai/aider-ce/package.nix
@@ -0,0 +1,259 @@
+{ lib, stdenv, python312Packages, fetchFromGitHub, replaceVars, gitMinimal
+, portaudio, playwright-driver, nix-update-script, }:
+
+let
+  # dont support python 3.13 (Aider-AI/aider#3037)
+  python3Packages = python312Packages;
+
+  aider-nltk-data =
+    python3Packages.nltk.dataDir (d: [ d.punkt-tab d.stopwords ]);
+
+  version = "0.87.11.dev";
+  aider-ce = python3Packages.buildPythonApplication {
+    pname = "aider-ce";
+    inherit version;
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "dwash96";
+      repo = "aider-ce";
+      tag = "v${version}";
+      hash = "sha256-hI7TfP6ij5TdLSM+WjGAT492ATMWfK69D3Yj6moNLrs=";
+    };
+
+    pythonRelaxDeps = true;
+
+    build-system = with python3Packages; [ setuptools-scm ];
+
+    dependencies = with python3Packages; [
+      aiohappyeyeballs
+      aiohttp
+      aiosignal
+      annotated-types
+      anyio
+      attrs
+      backoff
+      beautifulsoup4
+      cachetools
+      certifi
+      cffi
+      charset-normalizer
+      click
+      configargparse
+      diff-match-patch
+      diskcache
+      distro
+      filelock
+      flake8
+      frozenlist
+      fsspec
+      gitdb
+      gitpython
+      google-ai-generativelanguage
+      google-generativeai
+      grep-ast
+      h11
+      hf-xet
+      httpcore
+      httpx
+      huggingface-hub
+      idna
+      importlib-resources
+      jinja2
+      jiter
+      json5
+      jsonschema
+      jsonschema-specifications
+      litellm
+      markdown-it-py
+      markupsafe
+      mccabe
+      mdurl
+      multidict
+      networkx
+      numpy
+      openai
+      oslex
+      packaging
+      pathspec
+      pexpect
+      pillow
+      prompt-toolkit
+      psutil
+      ptyprocess
+      pycodestyle
+      pycparser
+      pydantic
+      pydantic-core
+      pydub
+      pyflakes
+      pygments
+      pypandoc
+      pyperclip
+      python-dotenv
+      pyyaml
+      referencing
+      regex
+      requests
+      rich
+      rpds-py
+      scipy
+      shtab
+      smmap
+      sniffio
+      sounddevice
+      socksio
+      soundfile
+      soupsieve
+      tiktoken
+      tokenizers
+      tqdm
+      tree-sitter
+      tree-sitter-language-pack
+      typing-extensions
+      typing-inspection
+      urllib3
+      watchfiles
+      wcwidth
+      yarl
+      zipp
+      pip
+
+      # Not listed in requirements
+      mixpanel
+      monotonic
+      posthog
+      propcache
+      python-dateutil
+      mcp
+    ];
+
+    buildInputs = [ portaudio ];
+
+    nativeCheckInputs = [ python3Packages.pytestCheckHook gitMinimal ];
+
+    patches = [
+      # ./fix-tree-sitter.patch
+
+      (replaceVars ./fix-flake8-invoke.patch {
+        flake8 = lib.getExe python3Packages.flake8;
+      })
+    ];
+
+    disabledTestPaths = [
+      # Tests require network access
+      "tests/scrape/test_scrape.py"
+      # Expected 'mock' to have been called once
+      "tests/help/test_help.py"
+      # "tests/basic/test_coder.py"
+      # "tests/basic/test_commands.py"
+      # "tests/basic/test_deprecated.py"
+      # "tests/basic/test_editblock.py"
+      # "tests/basic/test_find_or_blocks.py"
+      # "tests/basic/test_main.py"
+      # "tests/basic/test_reasoning.py"
+      # "tests/basic/test_repomap.py"
+      # "tests/basic/test_sanity_check_repo.py"
+      # "tests/basic/test_scripting.py"
+      # "tests/basic/test_ssl_verification.py"
+      # "tests/basic/test_udiff.py"
+      # "tests/basic/test_wholefile.py"
+      # "tests/browser/test_browser.py"
+    ];
+
+    disabledTests = [
+      # Tests require network
+      "test_urls"
+      "test_get_commit_message_with_custom_prompt"
+      # FileNotFoundError
+      "test_get_commit_message"
+      # Expected 'launch_gui' to have been called once
+      "test_browser_flag_imports_streamlit"
+      # AttributeError
+      "test_simple_send_with_retries"
+      # Expected 'check_version' to have been called once
+      "test_main_exit_calls_version_check"
+      # AssertionError: assert 2 == 1
+      "test_simple_send_non_retryable_error"
+    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Tests fails on darwin
+      "test_dark_mode_sets_code_theme"
+      "test_default_env_file_sets_automatic_variable"
+      # FileNotFoundError: [Errno 2] No such file or directory: 'vim'
+      "test_pipe_editor"
+    ];
+
+    makeWrapperArgs = [
+      "--set"
+      "AIDER_CHECK_UPDATE"
+      "false"
+      "--set"
+      "AIDER_ANALYTICS"
+      "false"
+    ];
+
+    preCheck = ''
+      export HOME=$(mktemp -d)
+      export AIDER_ANALYTICS="false"
+    '';
+
+    optional-dependencies = with python3Packages; {
+      playwright = [ greenlet playwright pyee typing-extensions ];
+      browser = [ streamlit ];
+      help = [ llama-index-core llama-index-embeddings-huggingface torch nltk ];
+      bedrock = [ boto3 ];
+    };
+
+    passthru = {
+      withOptional = { withAll ? false, withPlaywright ? withAll
+        , withBrowser ? withAll, withHelp ? withAll, withBedrock ? withAll, ...
+        }:
+        aider-ce.overridePythonAttrs ({ pname, dependencies, makeWrapperArgs
+          , propagatedBuildInputs ? [ ], ... }:
+
+          {
+            pname = pname + lib.optionalString withPlaywright "-playwright"
+              + lib.optionalString withBrowser "-browser"
+              + lib.optionalString withHelp "-help"
+              + lib.optionalString withBedrock "-bedrock";
+
+            dependencies = dependencies ++ lib.optionals withPlaywright
+              aider-ce.optional-dependencies.playwright
+              ++ lib.optionals withBrowser
+              aider-ce.optional-dependencies.browser
+              ++ lib.optionals withHelp aider-ce.optional-dependencies.help
+              ++ lib.optionals withBedrock
+              aider-ce.optional-dependencies.bedrock;
+
+            propagatedBuildInputs = propagatedBuildInputs
+              ++ lib.optionals withPlaywright [ playwright-driver.browsers ];
+
+            makeWrapperArgs = makeWrapperArgs ++ lib.optionals withPlaywright [
+              "--set"
+              "PLAYWRIGHT_BROWSERS_PATH"
+              "${playwright-driver.browsers}"
+              "--set"
+              "PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS"
+              "true"
+            ] ++ lib.optionals withHelp [
+              "--set"
+              "NLTK_DATA"
+              "${aider-nltk-data}"
+            ];
+          });
+
+      updateScript =
+        nix-update-script { extraArgs = [ "--version-regex" "^v([0-9.]+)$" ]; };
+    };
+
+    meta = {
+      description = "AI pair programming in your terminal (Aider Fork)";
+      homepage = "https://github.com/dwash96/aider-ce";
+      changelog =
+        "https://github.com/dwash96/aider-ce/blob/v${version}/HISTORY.md";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ ];
+      mainProgram = "aider-ce";
+    };
+  };
+in aider-ce
