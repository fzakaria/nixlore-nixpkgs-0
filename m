From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitizen: 4.13.9 -> 4.16.4
Date: Thu, 23 Jul 2026 10:27:59 +0000
Message-ID: <539725.c5057348930@nixpkgs.nixlore.dev>
In-Reply-To: <539725@nixpkgs.nixlore.dev>
References: <539725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539725#issuecomment-5057348930
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Labeled for backport because the package is broken in NixOS 26.05:

```
nix run nixpkgs/nixos-26.05#commitizen
error: Cannot build '/nix/store/sqlq9923y64gnl57zvvw27kkzpny2413-python3.13-commitizen-4.13.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/aal8r50v78px09596w9ambr4m9qfyhyx-python3.13-commitizen-4.13.9
         /nix/store/z415hwqsd8wrxzhm7k6hjf27yivz6a63-python3.13-commitizen-4.13.9-dist
       Last 25 log lines:
       >         ],
       >     )
       >     @pytest.mark.usefixtures("python_version", "consistent_terminal_output")
       >     def test_invalid_command(util: UtilFixture, capsys, file_regression, arg):
       >         with pytest.raises(NoCommandFoundError):
       >             util.run_cli(arg)
       >         out, err = capsys.readouterr()
       >         assert out == ""
       > >       file_regression.check(err, extension=".txt")
       > E       AssertionError: FILES DIFFER:
       > E       /build/pytest-of-nixbld/pytest-0/test_invalid_command_py_3_13_i0/test_invalid_command_py_3_13_invalidCommand_.txt
       > E       /build/pytest-of-nixbld/pytest-0/test_invalid_command_py_3_13_i0/test_invalid_command_py_3_13_invalidCommand_.obtained.txt
       > E       HTML DIFF: /build/pytest-of-nixbld/pytest-0/test_invalid_command_py_3_13_i0/test_invalid_command_py_3_13_invalidCommand_.obtained.diff.html
       > E       ---
       > E       +++
       > E       @@ -1,3 +1,3 @@
       > E        usage: cz [-h] [--config CONFIG] [--debug] [-n NAME] [-nr NO_RAISE]
       > E                  {init,commit,c,ls,example,info,schema,bump,changelog,ch,check,version} ...
       > E       -cz: error: argument {init,commit,c,ls,example,info,schema,bump,changelog,ch,check,version}: invalid choice: 'invalidCommand' (choose from init, commit, c, ls, example, info, schema, bump, changelog, ch, check, version)
       > E       +cz: error: argument {init,commit,c,ls,example,info,schema,bump,changelog,ch,check,version}: invalid choice: 'invalidCommand' (choose from 'init', 'commit', 'c', 'ls', 'example', 'info', 'schema', 'bump', 'changelog', 'ch', 'check', 'version')
       >
       > tests/test_cli.py:43: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_cli.py::test_invalid_command[py_3.13-invalidCommand] - AssertionError: FILES DIFFER:
       > ================ 1 failed, 1215 passed, 16 deselected in 27.03s ================
       For full logs, run:
         nix log /nix/store/sqlq9923y64gnl57zvvw27kkzpny2413-python3.13-commitizen-4.13.9.drv
```
