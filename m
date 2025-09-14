From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry: 2.1.4 -> 2.2.0
Date: Sun, 14 Sep 2025 16:39:06 +0000
Message-ID: <442939.c3289676343@nixpkgs.nixlore.dev>
In-Reply-To: <442939@nixpkgs.nixlore.dev>
References: <442939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442939#issuecomment-3289676343
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442939`
Commit: `dce979e4889d94e830c21ce84cf50af1a4779573`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-export.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist

  :white_check_mark: 8 packages built:

- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-poeblix
- poetryPlugins.poetry-plugin-poeblix.dist
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-shell.dist

---

Error logs: `aarch64-linux`

poetryPlugins.poetry-plugin-export
<pre>        exporter.export(&quot;requirements.txt&quot;, tmp_path, &quot;requirements.txt&quot;)

        with (tmp_path / &quot;requirements.txt&quot;).open(encoding=&quot;utf-8&quot;) as f:
            content = f.read()

&gt;       assert content == &quot;\n&quot;.join(expected) + &quot;\n&quot;
E       assert &#x27;bar==1.2.2 ;...ion &lt; &quot;4.0&quot;\n&#x27; == &#x27;bar==1.2.2 ;...ion &lt; &quot;4.0&quot;\n&#x27;
E
E         Skipping 81 identical leading characters in diff, use -v to show
E           n &lt; &quot;4.0&quot;
E         + baz==1.2.3 ; python_version == &quot;2.7&quot; or python_version &gt;= &quot;3.6&quot; and python_version &lt; &quot;4.0&quot;
E           foo==1.2.1 ; python_version == &quot;2.7&quot; or python_version &gt;= &quot;3.6&quot; and python_version &lt; &quot;4.0&quot;

tests/test_exporter.py:1882: AssertionError
------------------------------ Captured log setup ------------------------------
WARNING  poetry.core.factory:factory.py:64 The &quot;poetry.dev-dependencies&quot; section is deprecated and will be removed in a future version. Use &quot;poetry.group.dev.dependencies&quot; instead.
=========================== short test summary info ============================
FAILED tests/test_exporter.py::test_exporter_exports_requirements_txt_without_dev_packages_by_default[1.1] - assert &#x27;bar==4.5.6 ;...ha256:12345\n&#x27; == &#x27;foo==1.2.3 ;...ha256:12345\n&#x27;
FAILED tests/test_exporter.py::test_exporter_exports_requirements_txt_with_dev_extras[1.1-False-expected1] - assert &#x27;bar==1.2.2 ;...ion &lt; &quot;4.0&quot;\n&#x27; == &#x27;bar==1.2.2 ;...ion &lt; &quot;4.0&quot;\n&#x27;
======================== 2 failed, 139 passed in 5.53s =========================</pre>

poetryPlugins.poetry-plugin-up
<pre>E         Omitting 1 identical items, use -vv to show
E         Differing items:
E         {&#x27;dependency-groups&#x27;: {&#x27;dev&#x27;: [&#x27;fred==1.1.1&#x27;, &#x27;plugh (&gt;=2.2.2,&lt;3.0.0)&#x27;, &#x27;xyzzy (&gt;=2.2.2,&lt;3.0.0)&#x27;, &#x27;nacho (&gt;=2.2.2,&lt;3.0...: [&#x27;foobar (&gt;=2.2.2,&lt;3.0.0)&#x27;
E
E         ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/e2e/test_e2e.py:386: AssertionError
------------------------------ Captured log setup ------------------------------
WARNING  poetry.core.packages.path_dependency:path_dependency.py:83 Path /absolute/path/to/my-package/dist/garply-0.1.0.tar.gz for garply does not exist
------------------------------ Captured log call -------------------------------
WARNING  virtualenv.seed.embed.base_embed:base_embed.py:38 The --no-wheel and --wheel options are deprecated. They have no effect for Python &gt; 3.8 as wheel is no longer bundled in virtualenv.
WARNING  poetry.core.packages.path_dependency:path_dependency.py:83 Path /absolute/path/to/my-package/dist/garply-0.1.0.tar.gz for garply does not exist
WARNING  poetry.core.packages.path_dependency:path_dependency.py:83 Path /absolute/path/to/my-package/dist/garply-0.1.0.tar.gz for garply does not exist
WARNING  poetry.core.packages.path_dependency:path_dependency.py:83 Path /absolute/path/to/my-package/dist/garply-0.1.0.tar.gz for garply does not exist
WARNING  poetry.core.packages.path_dependency:path_dependency.py:83 Path /absolute/path/to/my-package/dist/garply-0.1.0.tar.gz for garply does not exist
WARNING  poetry.core.packages.path_dependency:path_dependency.py:83 Path /absolute/path/to/my-package/dist/garply-0.1.0.tar.gz for garply does not exist
=========================== short test summary info ============================
FAILED tests/e2e/test_e2e.py::test_command_with_latest_project - AssertionError: assert {&#x27;project&#x27;: {....2,&lt;3.0.0)&#x27;]}} == {&#x27;project&#x27;: {...1....
FAILED tests/e2e/test_e2e.py::test_command_preserve_wildcard_project - AssertionError: assert {&#x27;project&#x27;: {....2,&lt;3.0.0)&#x27;]}} == {&#x27;project&#x27;: {...1....
=================== 2 failed, 50 passed, 1 skipped in 11.56s ===================</pre>
