From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.symbex: revert disabled tests due to click issue
Date: Sat, 22 Nov 2025 19:06:04 +0000
Message-ID: <464066.c3566974277@nixpkgs.nixlore.dev>
In-Reply-To: <464066@nixpkgs.nixlore.dev>
References: <464066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464066#issuecomment-3566974277
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464066`
Commit: `e7e3addf2f53bfb3571b57a68ca50c91f49c92bf`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python312Packages.llm-fragments-symbex
- python312Packages.llm-fragments-symbex.dist
- python312Packages.symbex
- python312Packages.symbex.dist
- python313Packages.llm-fragments-symbex
- python313Packages.llm-fragments-symbex.dist
- python313Packages.symbex
- python313Packages.symbex.dist

---

Error logs: `aarch64-darwin`

python312Packages.symbex
<pre>    def test_output(extra_args, expected, expected_error):
        runner = CliRunner()
        with runner.isolated_filesystem():
            open(&quot;symbex.py&quot;, &quot;w&quot;).write(&quot;def blah():\n    pass\n&quot;)
            result = runner.invoke(
                cli,
                [&quot;blah&quot;, &quot;-s&quot;] + extra_args,
                catch_exceptions=False,
            )
        if expected_error:
            assert result.exit_code != 0
&gt;           assert expected_error in result.stdout
E           AssertionError: assert &#x27;--id-prefix can only be used with --csv, --tsv, --json or --nl&#x27; in &#x27;&#x27;
E            +  where &#x27;&#x27; = &lt;Result SystemExit(1)&gt;.stdout

tests/test_output.py:43: AssertionError
=========================== short test summary info ============================
FAILED tests/test_output.py::test_output[extra_args5-None-Only one of --csv, --tsv, --json, --nl can be used] - AssertionError: assert &#x27;Only one of --csv, --tsv, --json, --nl can be used&#x27;...
FAILED tests/test_output.py::test_output[extra_args6-None---id-prefix can only be used with --csv, --tsv, --json or --nl] - AssertionError: assert &#x27;--id-prefix can only be used with --csv, --tsv, --j...
================== 2 failed, 89 passed, 1 deselected in 1.81s ==================</pre>

python313Packages.symbex
<pre>    def test_output(extra_args, expected, expected_error):
        runner = CliRunner()
        with runner.isolated_filesystem():
            open(&quot;symbex.py&quot;, &quot;w&quot;).write(&quot;def blah():\n    pass\n&quot;)
            result = runner.invoke(
                cli,
                [&quot;blah&quot;, &quot;-s&quot;] + extra_args,
                catch_exceptions=False,
            )
        if expected_error:
            assert result.exit_code != 0
&gt;           assert expected_error in result.stdout
E           AssertionError: assert &#x27;--id-prefix can only be used with --csv, --tsv, --json or --nl&#x27; in &#x27;&#x27;
E            +  where &#x27;&#x27; = &lt;Result SystemExit(1)&gt;.stdout

tests/test_output.py:43: AssertionError
=========================== short test summary info ============================
FAILED tests/test_output.py::test_output[extra_args5-None-Only one of --csv, --tsv, --json, --nl can be used] - AssertionError: assert &#x27;Only one of --csv, --tsv, --json, --nl can be used&#x27;...
FAILED tests/test_output.py::test_output[extra_args6-None---id-prefix can only be used with --csv, --tsv, --json or --nl] - AssertionError: assert &#x27;--id-prefix can only be used with --csv, --tsv, --j...
================== 2 failed, 89 passed, 1 deselected in 1.61s ==================</pre>
