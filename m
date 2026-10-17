From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.62.0 -> 7.71.0
Date: Sat, 17 Oct 2026 23:23:52 +0000
Message-ID: <575415.c6243030163@nixpkgs.nixlore.dev>
In-Reply-To: <575415@nixpkgs.nixlore.dev>
References: <575415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575415#issuecomment-6243030163
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575415`
Commit: `1dba0a952ca9131be7240013e16b72e8055f90b4`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- atopile
- crewai
- open-webui
- python313Packages.atopile
- python314Packages.atopile

  ✅ 31 packages built:

- aider-chat-with-bedrock
- aider-chat-with-playwright
- aider-chat
- gnome-frog
- aider-chat-with-browser
- adscan
- aider-chat-with-help
- aider-chat-full
- lasuite-drive
- lasuite-docs
- lasuite-meet
- python313Packages.chromadb
- python313Packages.ploomber-core
- python313Packages.posthog
- python314Packages.chromadb
- python314Packages.crewai
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.langchain-chroma
- python313Packages.jupysql-plugin
- python314Packages.ploomber-core
- python314Packages.posthog
- python313Packages.llama-index-vector-stores-chroma
- tftui
- python313Packages.jupysql
- seagoat
- python313Packages.langchain-chroma
- python313Packages.crewai
- python314Packages.llama-index-vector-stores-chroma
- vectorcode
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/qvgb1iwn42kvk1mrz1ksg1zy0k924ii3-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/qvgb1iwn42kvk1mrz1ksg1zy0k924ii3-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/qvgb1iwn42kvk1mrz1ksg1zy0k924ii3-python3.14-scikit-build-core-1.0.2/lib/python3.14/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

crewai
<pre>lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_with_nonexistent_attr
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:60: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;nonexistent_attr&quot;)

lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:69: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

../../../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-f224grtd&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-3ywpo0ei&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_flow_conversation.py::TestConversationalFlow::test_conversational_turn_emits_message_and_route_events - AssertionError: assert [(&#x27;assistant&#x27;... &#x27;just chat&#x27;)] == [(&#x27;user&#x27;, &#x27;ju...&#x27;h...
==== 1 failed, 3114 passed, 28 skipped, 6451 warnings in 111.83s (0:01:51) =====</pre>

open-webui
<pre>stripping (with command strip and flags -S -p) in /nix/store/qgi0g65cg9rivh64yl012sa4xq0lhpky-open-webui-0.12.3/lib /nix/store/qgi0g65cg9rivh64yl012sa4xq0lhpky-open-webui-0.12.3/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/qgi0g65cg9rivh64yl012sa4xq0lhpky-open-webui-0.12.3/bin/open-webui&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --set FRONTEND_BUILD_DIR /nix/store/88raxqhjdyfh85kdkl4970mgaggs7scq-open-webui-frontend-0.12.3/share/open-webui
Backtrace:
197 makeShellWrapper /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
264 _callImplicitHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
281 _eval /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
220 runHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1666 fixupPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1771 runPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1826 genericBuild /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

python313Packages.atopile
<pre>    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/ysyzjcgq961kfyc8azinqhd0723pmg5z-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/builder/builder.py&quot;, line 495, in build
    self.config.build(
    ~~~~~~~~~~~~~~~~~^
        build_args=build_args,
        ^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        build_type=build_type,
        ^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/ysyzjcgq961kfyc8azinqhd0723pmg5z-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 339, in build
    self._build(*local_args, *build_args)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ysyzjcgq961kfyc8azinqhd0723pmg5z-python3.13-scikit-build-core-1.0.2/lib/python3.13/site-packages/scikit_build_core/cmake.py&quot;, line 350, in _build
    raise FailedLiveProcessError(msg) from None
scikit_build_core.errors.FailedLiveProcessError: CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
