From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.click: fix SystemExit(1) when using click.File's stdin support
Date: Sat, 22 Nov 2025 19:08:10 +0000
Message-ID: <459528.c3566975739@nixpkgs.nixlore.dev>
In-Reply-To: <459528@nixpkgs.nixlore.dev>
References: <459528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459528#issuecomment-3566975739
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it appears there's still an issue on linux and Darwin:
```sh
symbex>     def test_output(extra_args, expected, expected_error):
symbex>         runner = CliRunner()
symbex>         with runner.isolated_filesystem():
symbex>             open("symbex.py", "w").write("def blah():\n    pass\n")
symbex>             result = runner.invoke(
symbex>                 cli,
symbex>                 ["blah", "-s"] + extra_args,
symbex>                 catch_exceptions=False,
symbex>             )
symbex>         if expected_error:
symbex>             assert result.exit_code != 0
symbex> >           assert expected_error in result.stdout
symbex> E           AssertionError: assert '--id-prefix can only be used with --csv, --tsv, --json or --nl' in ''
symbex> E            +  where '' = <Result SystemExit(1)>.stdout
symbex>
symbex> tests/test_output.py:43: AssertionError
symbex> =========================== short test summary info ============================
symbex> FAILED tests/test_output.py::test_output[extra_args5-None-Only one of --csv, --tsv, --json, --nl can be used] - AssertionError: assert 'Only one of --csv, --tsv, --json, --nl can be used'...
symbex> FAILED tests/test_output.py::test_output[extra_args6-None---id-prefix can only be used with --csv, --tsv, --json or --nl] - AssertionError: assert '--id-prefix can only be used with --csv, --tsv, --j...
```
