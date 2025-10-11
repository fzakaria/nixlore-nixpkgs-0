From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Sat, 11 Oct 2025 16:46:16 +0000
Message-ID: <450602.rc2423042666@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2421303699@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2421303699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2423042666
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -49,13 +49,15 @@ buildPythonPackage {
> [...]
>        version = "0.24.0";
>        src = fetchPypi {
>          inherit version;
>          inherit (tree-sitter) pname;
>          hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";
>        };
> +      # No tests in the pypi source
> +      doCheck = false;

@MattSturgeon I tried to use the GH src, and the tests failed with:
```
pytest flags: -m pytest -k not\ \(test_dot_graphs\)
============================= test session starts ==============================
platform linux -- Python 3.13.7, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 59 items / 1 deselected / 58 selected                                

tests/test_language.py ...........F.                                     [ 22%]
tests/test_lookahead_iterator.py F                                       [ 24%]
tests/test_node.py FFFFF..FFFFFFFF                                       [ 50%]
tests/test_parser.py .F.FFFFF.F.FFFF                                     [ 75%]
tests/test_query.py FFFatal Python error: Segmentation fault

Current thread 0x00007ffff7603740 (most recent call first):
  File "/build/source/tests/test_query.py", line 36 in test_errors
  File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/unittest/case.py", line 606 in _callTestMethod
  File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/unittest/case.py", line 651 in run
  File "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/unittest/case.py", line 707 in __call__
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/unittest.py", line 351 in runtest
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 178 in pytest_runtest_call
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 246 in <lambda>
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 344 in from_call
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 245 in call_and_report
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 136 in runtestprotocol
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 117 in pytest_runtest_protocol
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 367 in pytest_runtestloop
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 343 in _main
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 289 in wrap_session
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 336 in pytest_cmdline_main
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/r6hw28r6vk1fsjdrcxwaq2wrag55ya45-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: tree_sitter_html._binding, tree_sitter_javascript._binding, tree_sitter_json._binding, tree_sitter_python._binding, tree_sitter_rust._binding (total: 5)
/nix/store/4xc7205b2pzc57r69i8vr2x7d5ww1qq3-pytest-check-hook/nix-support/setup-hook: line 23:   225 Segmentation fault         (core dumped) /nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13 "${flagsArray[@]}"
```
