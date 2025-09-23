From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setproctitle: 1.3.6 -> 1.3.7
Date: Tue, 23 Sep 2025 07:27:39 +0000
Message-ID: <444696.rc2371424641@nixpkgs.nixlore.dev>
In-Reply-To: <444696.rc2366696917@nixpkgs.nixlore.dev>
References: <444696@nixpkgs.nixlore.dev> <444696.rc2366696917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444696#discussion_r2371424641
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
> @@ -5,31 +5,35 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ setuptools ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    procps

They don't for me

```
      Last 25 log lines:
       >     print(os.getpid())
       >     print(os.popen("ps -x -o pid,command 2> /dev/null").read())
       >     """,
       >             executable=pyrun,
       >             args=" ".join(["foo", "bar", "baz"]),
       >         )
       >         lines = [line for line in rv.splitlines() if line]
       >         pid = lines.pop(0)
       >         pids = dict([r.strip().split(None, 1) for r in lines])
       >     
       > >       title = _clean_up_title(pids[pid])
       >                                 ^^^^^^^^^
       > E       KeyError: '318'
       >
       > tests/setproctitle_test.py:389: KeyError
       > =========================== short test summary info ============================
       > FAILED tests/setproctitle_test.py::test_setproctitle - KeyError: '205'
       > FAILED tests/setproctitle_test.py::test_issue_8 - KeyError: '214'
       > FAILED tests/setproctitle_test.py::test_large_cmdline - KeyError: '217'
       > FAILED tests/setproctitle_test.py::test_unicode - KeyError: '220'
       > FAILED tests/setproctitle_test.py::test_weird_args - KeyError: '223'
       > FAILED tests/setproctitle_test.py::test_weird_path - KeyError: '228'
       > FAILED tests/setproctitle_test.py::test_embedded - KeyError: '315'
       > FAILED tests/setproctitle_test.py::test_embedded_many_args - KeyError: '318'
       > =================== 8 failed, 17 passed, 3 skipped in 2.56s ====================
```
