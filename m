From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: move to top-level
Date: Wed, 16 Jul 2025 02:19:13 +0000
Message-ID: <425652.patch.1fc689174150@nixpkgs.nixlore.dev>
In-Reply-To: <425652@nixpkgs.nixlore.dev>
References: <425652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425652/commits/1fc68917415080b32068d545748b202ef5076fc3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not provide a public Python API.
---
 .../ai/aider-chat/fix-flake8-invoke.patch     |  13 +
 pkgs/by-name/ai/aider-chat/package.nix        | 291 +++++++++++++
 .../python-modules/aider-chat/default.nix     | 401 ------------------
 .../aider-chat/fix-flake8-invoke.patch        |  13 -
 pkgs/top-level/all-packages.nix               |  22 +-
 pkgs/top-level/python-packages.nix            |   2 -
 6 files changed, 309 insertions(+), 433 deletions(-)
 create mode 100644 pkgs/by-name/ai/aider-chat/fix-flake8-invoke.patch
 create mode 100644 pkgs/by-name/ai/aider-chat/package.nix
 delete mode 100644 pkgs/development/python-modules/aider-chat/default.nix
 delete mode 100644 pkgs/development/python-modules/aider-chat/fix-flake8-invoke.patch

diff --git a/pkgs/by-name/ai/aider-chat/fix-flake8-invoke.patch b/pkgs/by-name/ai/aider-chat/fix-flake8-invoke.patch
new file mode 100644
index 000000000000..80b3ba9f645c
--- /dev/null
+++ b/pkgs/by-name/ai/aider-chat/fix-flake8-invoke.patch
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
diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
new file mode 100644
index 000000000000..60ca5809d185
--- /dev/null
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -0,0 +1,291 @@
+{
+  lib,
+  stdenv,
+  python312Packages,
+  fetchFromGitHub,
+  replaceVars,
+  gitMinimal,
+  portaudio,
+  playwright-driver,
+  nix-update-script,
+}:
+
+let
+  # dont support python 3.13 (Aider-AI/aider#3037)
+  python3Packages = python312Packages;
+
+  aider-nltk-data = python3Packages.nltk.dataDir (d: [
+    d.punkt-tab
+    d.stopwords
+  ]);
+
+  version = "0.85.1";
+  aider-chat = python3Packages.buildPythonApplication {
+    pname = "aider-chat";
+    inherit version;
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "Aider-AI";
+      repo = "aider";
+      tag = "v${version}";
+      hash = "sha256-T2v07AFhrpq9a3XEU2B2orSu0afZFUsb3FRTBcJHDoQ=";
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
+    ];
+
+    buildInputs = [ portaudio ];
+
+    nativeCheckInputs = [
+      python3Packages.pytestCheckHook
+      gitMinimal
+    ];
+
+    patches = [
+      (replaceVars ./fix-flake8-invoke.patch {
+        flake8 = lib.getExe python3Packages.flake8;
+      })
+    ];
+
+    disabledTestPaths = [
+      # Tests require network access
+      "tests/scrape/test_scrape.py"
+      "tests/basic/test_repomap.py"
+      # Expected 'mock' to have been called once
+      "tests/help/test_help.py"
+    ];
+
+    disabledTests =
+      [
+        # Tests require network
+        "test_urls"
+        "test_get_commit_message_with_custom_prompt"
+        "test_cmd_tokens_output"
+        # FileNotFoundError
+        "test_get_commit_message"
+        # Expected 'launch_gui' to have been called once
+        "test_browser_flag_imports_streamlit"
+        # AttributeError
+        "test_simple_send_with_retries"
+        # Expected 'check_version' to have been called once
+        "test_main_exit_calls_version_check"
+        # AssertionError: assert 2 == 1
+        "test_simple_send_non_retryable_error"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # Tests fails on darwin
+        "test_dark_mode_sets_code_theme"
+        "test_default_env_file_sets_automatic_variable"
+        # FileNotFoundError: [Errno 2] No such file or directory: 'vim'
+        "test_pipe_editor"
+      ];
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
+      playwright = [
+        greenlet
+        playwright
+        pyee
+        typing-extensions
+      ];
+      browser = [
+        streamlit
+      ];
+      help = [
+        llama-index-core
+        llama-index-embeddings-huggingface
+        torch
+        nltk
+      ];
+      bedrock = [
+        boto3
+      ];
+    };
+
+    passthru = {
+      withOptional =
+        {
+          withPlaywright ? false,
+          withBrowser ? false,
+          withHelp ? false,
+          withBedrock ? false,
+          withAll ? false,
+          ...
+        }:
+        aider-chat.overridePythonAttrs (
+          {
+            dependencies,
+            makeWrapperArgs,
+            propagatedBuildInputs ? [ ],
+            ...
+          }:
+
+          {
+            dependencies =
+              dependencies
+              ++ lib.optionals (withAll || withPlaywright) aider-chat.optional-dependencies.playwright
+              ++ lib.optionals (withAll || withBrowser) aider-chat.optional-dependencies.browser
+              ++ lib.optionals (withAll || withHelp) aider-chat.optional-dependencies.help
+              ++ lib.optionals (withAll || withBedrock) aider-chat.optional-dependencies.bedrock;
+
+            propagatedBuildInputs =
+              propagatedBuildInputs
+              ++ lib.optionals (withAll || withPlaywright) [ playwright-driver.browsers ];
+
+            makeWrapperArgs =
+              makeWrapperArgs
+              ++ lib.optionals (withAll || withPlaywright) [
+                "--set"
+                "PLAYWRIGHT_BROWSERS_PATH"
+                "${playwright-driver.browsers}"
+                "--set"
+                "PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS"
+                "true"
+              ]
+              ++ lib.optionals (withAll || withHelp) [
+                "--set"
+                "NLTK_DATA"
+                "${aider-nltk-data}"
+              ];
+          }
+        );
+
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "^v([0-9.]+)$"
+        ];
+      };
+    };
+
+    meta = {
+      description = "AI pair programming in your terminal";
+      homepage = "https://github.com/Aider-AI/aider";
+      changelog = "https://github.com/Aider-AI/aider/blob/v${version}/HISTORY.md";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
+        happysalada
+        yzx9
+      ];
+      mainProgram = "aider";
+    };
+  };
+in
+aider-chat
diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
deleted file mode 100644
index 11cbaaa39908..000000000000
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ /dev/null
@@ -1,401 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  replaceVars,
-  gitMinimal,
-  portaudio,
-  playwright-driver,
-  pythonOlder,
-  pythonAtLeast,
-  setuptools-scm,
-  aiohappyeyeballs,
-  aiohttp,
-  aiosignal,
-  annotated-types,
-  anyio,
-  attrs,
-  backoff,
-  beautifulsoup4,
-  cachetools,
-  certifi,
-  cffi,
-  charset-normalizer,
-  click,
-  configargparse,
-  diff-match-patch,
-  diskcache,
-  distro,
-  filelock,
-  flake8,
-  frozenlist,
-  fsspec,
-  gitdb,
-  gitpython,
-  google-ai-generativelanguage,
-  google-generativeai,
-  grep-ast,
-  h11,
-  hf-xet,
-  httpcore,
-  httpx,
-  huggingface-hub,
-  idna,
-  importlib-resources,
-  jinja2,
-  jiter,
-  json5,
-  jsonschema,
-  jsonschema-specifications,
-  litellm,
-  markdown-it-py,
-  markupsafe,
-  mccabe,
-  mdurl,
-  multidict,
-  networkx,
-  numpy,
-  openai,
-  oslex,
-  packaging,
-  pathspec,
-  pexpect,
-  pillow,
-  prompt-toolkit,
-  psutil,
-  ptyprocess,
-  pycodestyle,
-  pycparser,
-  pydantic,
-  pydantic-core,
-  pydub,
-  pyflakes,
-  pygments,
-  pypandoc,
-  pyperclip,
-  python-dotenv,
-  pyyaml,
-  referencing,
-  regex,
-  requests,
-  rich,
-  rpds-py,
-  scipy,
-  shtab,
-  smmap,
-  sniffio,
-  sounddevice,
-  socksio,
-  soundfile,
-  soupsieve,
-  tiktoken,
-  tokenizers,
-  tqdm,
-  tree-sitter,
-  tree-sitter-language-pack,
-  typing-extensions,
-  typing-inspection,
-  urllib3,
-  watchfiles,
-  wcwidth,
-  yarl,
-  zipp,
-  pip,
-  mixpanel,
-  monotonic,
-  posthog,
-  propcache,
-  python-dateutil,
-  pytestCheckHook,
-  greenlet,
-  playwright,
-  pyee,
-  streamlit,
-  llama-index-core,
-  llama-index-embeddings-huggingface,
-  torch,
-  nltk,
-  boto3,
-  nix-update-script,
-}:
-
-let
-  aider-nltk-data = nltk.dataDir (d: [
-    d.punkt-tab
-    d.stopwords
-  ]);
-
-  version = "0.85.1";
-  aider-chat = buildPythonPackage {
-    pname = "aider-chat";
-    inherit version;
-    pyproject = true;
-
-    # dont support python 3.13 (Aider-AI/aider#3037)
-    disabled = pythonOlder "3.10" || pythonAtLeast "3.13";
-
-    src = fetchFromGitHub {
-      owner = "Aider-AI";
-      repo = "aider";
-      tag = "v${version}";
-      hash = "sha256-T2v07AFhrpq9a3XEU2B2orSu0afZFUsb3FRTBcJHDoQ=";
-    };
-
-    pythonRelaxDeps = true;
-
-    build-system = [ setuptools-scm ];
-
-    dependencies = [
-      aiohappyeyeballs
-      aiohttp
-      aiosignal
-      annotated-types
-      anyio
-      attrs
-      backoff
-      beautifulsoup4
-      cachetools
-      certifi
-      cffi
-      charset-normalizer
-      click
-      configargparse
-      diff-match-patch
-      diskcache
-      distro
-      filelock
-      flake8
-      frozenlist
-      fsspec
-      gitdb
-      gitpython
-      google-ai-generativelanguage
-      google-generativeai
-      grep-ast
-      h11
-      hf-xet
-      httpcore
-      httpx
-      huggingface-hub
-      idna
-      importlib-resources
-      jinja2
-      jiter
-      json5
-      jsonschema
-      jsonschema-specifications
-      litellm
-      markdown-it-py
-      markupsafe
-      mccabe
-      mdurl
-      multidict
-      networkx
-      numpy
-      openai
-      oslex
-      packaging
-      pathspec
-      pexpect
-      pillow
-      prompt-toolkit
-      psutil
-      ptyprocess
-      pycodestyle
-      pycparser
-      pydantic
-      pydantic-core
-      pydub
-      pyflakes
-      pygments
-      pypandoc
-      pyperclip
-      python-dotenv
-      pyyaml
-      referencing
-      regex
-      requests
-      rich
-      rpds-py
-      scipy
-      shtab
-      smmap
-      sniffio
-      sounddevice
-      socksio
-      soundfile
-      soupsieve
-      tiktoken
-      tokenizers
-      tqdm
-      tree-sitter
-      tree-sitter-language-pack
-      typing-extensions
-      typing-inspection
-      urllib3
-      watchfiles
-      wcwidth
-      yarl
-      zipp
-      pip
-
-      # Not listed in requirements
-      mixpanel
-      monotonic
-      posthog
-      propcache
-      python-dateutil
-    ];
-
-    buildInputs = [ portaudio ];
-
-    nativeCheckInputs = [
-      pytestCheckHook
-      gitMinimal
-    ];
-
-    patches = [
-      (replaceVars ./fix-flake8-invoke.patch {
-        flake8 = lib.getExe flake8;
-      })
-    ];
-
-    disabledTestPaths = [
-      # Tests require network access
-      "tests/scrape/test_scrape.py"
-      "tests/basic/test_repomap.py"
-      # Expected 'mock' to have been called once
-      "tests/help/test_help.py"
-    ];
-
-    disabledTests =
-      [
-        # Tests require network
-        "test_urls"
-        "test_get_commit_message_with_custom_prompt"
-        "test_cmd_tokens_output"
-        # FileNotFoundError
-        "test_get_commit_message"
-        # Expected 'launch_gui' to have been called once
-        "test_browser_flag_imports_streamlit"
-        # AttributeError
-        "test_simple_send_with_retries"
-        # Expected 'check_version' to have been called once
-        "test_main_exit_calls_version_check"
-        # AssertionError: assert 2 == 1
-        "test_simple_send_non_retryable_error"
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        # Tests fails on darwin
-        "test_dark_mode_sets_code_theme"
-        "test_default_env_file_sets_automatic_variable"
-        # FileNotFoundError: [Errno 2] No such file or directory: 'vim'
-        "test_pipe_editor"
-      ];
-
-    makeWrapperArgs = [
-      "--set"
-      "AIDER_CHECK_UPDATE"
-      "false"
-      "--set"
-      "AIDER_ANALYTICS"
-      "false"
-    ];
-
-    preCheck = ''
-      export HOME=$(mktemp -d)
-      export AIDER_ANALYTICS="false"
-    '';
-
-    optional-dependencies = {
-      playwright = [
-        greenlet
-        playwright
-        pyee
-        typing-extensions
-      ];
-      browser = [
-        streamlit
-      ];
-      help = [
-        llama-index-core
-        llama-index-embeddings-huggingface
-        torch
-        nltk
-      ];
-      bedrock = [
-        boto3
-      ];
-    };
-
-    passthru = {
-      withOptional =
-        {
-          withPlaywright ? false,
-          withBrowser ? false,
-          withHelp ? false,
-          withBedrock ? false,
-          withAll ? false,
-          ...
-        }:
-        aider-chat.overridePythonAttrs (
-          {
-            dependencies,
-            makeWrapperArgs,
-            propagatedBuildInputs ? [ ],
-            ...
-          }:
-
-          {
-            dependencies =
-              dependencies
-              ++ lib.optionals (withAll || withPlaywright) aider-chat.optional-dependencies.playwright
-              ++ lib.optionals (withAll || withBrowser) aider-chat.optional-dependencies.browser
-              ++ lib.optionals (withAll || withHelp) aider-chat.optional-dependencies.help
-              ++ lib.optionals (withAll || withBedrock) aider-chat.optional-dependencies.bedrock;
-
-            propagatedBuildInputs =
-              propagatedBuildInputs
-              ++ lib.optionals (withAll || withPlaywright) [ playwright-driver.browsers ];
-
-            makeWrapperArgs =
-              makeWrapperArgs
-              ++ lib.optionals (withAll || withPlaywright) [
-                "--set"
-                "PLAYWRIGHT_BROWSERS_PATH"
-                "${playwright-driver.browsers}"
-                "--set"
-                "PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS"
-                "true"
-              ]
-              ++ lib.optionals (withAll || withHelp) [
-                "--set"
-                "NLTK_DATA"
-                "${aider-nltk-data}"
-              ];
-          }
-        );
-
-      updateScript = nix-update-script {
-        extraArgs = [
-          "--version-regex"
-          "^v([0-9.]+)$"
-        ];
-      };
-    };
-
-    meta = {
-      description = "AI pair programming in your terminal";
-      homepage = "https://github.com/Aider-AI/aider";
-      changelog = "https://github.com/Aider-AI/aider/blob/v${version}/HISTORY.md";
-      license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [
-        happysalada
-        yzx9
-      ];
-      mainProgram = "aider";
-    };
-  };
-in
-aider-chat
diff --git a/pkgs/development/python-modules/aider-chat/fix-flake8-invoke.patch b/pkgs/development/python-modules/aider-chat/fix-flake8-invoke.patch
deleted file mode 100644
index 80b3ba9f645c..000000000000
--- a/pkgs/development/python-modules/aider-chat/fix-flake8-invoke.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/aider/linter.py	2025-05-28 17:12:07.177786621 +0000
-+++ b/aider/linter.py	2025-05-28 17:12:45.834897524 +0000
-@@ -136,9 +136,7 @@
-     def flake8_lint(self, rel_fname):
-         fatal = "E9,F821,F823,F831,F406,F407,F701,F702,F704,F706"
-         flake8_cmd = [
--            sys.executable,
--            "-m",
--            "flake8",
-+            "@flake8@",
-             f"--select={fatal}",
-             "--show-source",
-             "--isolated",
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9b1e511533c..c4200ba6028b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -201,27 +201,15 @@ with pkgs;
     } ../build-support/setup-hooks/add-bin-to-path.sh
   ) { };
 
-  aider-chat = with python312Packages; toPythonApplication aider-chat;
+  aider-chat-with-playwright = aider-chat.withOptional { withPlaywright = true; };
 
-  aider-chat-with-playwright =
-    with python312Packages;
-    toPythonApplication (aider-chat.withOptional { withPlaywright = true; });
+  aider-chat-with-browser = aider-chat.withOptional { withBrowser = true; };
 
-  aider-chat-with-browser =
-    with python312Packages;
-    toPythonApplication (aider-chat.withOptional { withBrowser = true; });
+  aider-chat-with-help = aider-chat.withOptional { withHelp = true; };
 
-  aider-chat-with-help =
-    with python312Packages;
-    toPythonApplication (aider-chat.withOptional { withHelp = true; });
+  aider-chat-with-bedrock = aider-chat.withOptional { withBedrock = true; };
 
-  aider-chat-with-bedrock =
-    with python312Packages;
-    toPythonApplication (aider-chat.withOptional { withBedrock = true; });
-
-  aider-chat-full =
-    with python312Packages;
-    toPythonApplication (aider-chat.withOptional { withAll = true; });
+  aider-chat-full = aider-chat.withOptional { withAll = true; };
 
   autoreconfHook = callPackage (
     {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86cadaed9737..e0aee70d2471 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -144,8 +144,6 @@ self: super: with self; {
 
   ahocorasick-rs = callPackage ../development/python-modules/ahocorasick-rs { };
 
-  aider-chat = callPackage ../development/python-modules/aider-chat { };
-
   aigpy = callPackage ../development/python-modules/aigpy { };
 
   ailment = callPackage ../development/python-modules/ailment { };
