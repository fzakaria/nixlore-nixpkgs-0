From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prometrix: 0.1.18-unstable-2024-04-30 -> 0.2.9-unstable-2026-03-01; krr: 1.7.1 -> 1.28.0
Date: Fri, 17 Apr 2026 11:31:06 +0000
Message-ID: <498992.rc3099916866@nixpkgs.nixlore.dev>
In-Reply-To: <498992.rc3040436713@nixpkgs.nixlore.dev>
References: <498992@nixpkgs.nixlore.dev> <498992.rc3040436713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498992#discussion_r3099916866
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -1,52 +1,64 @@
> [...]
>    ];
>  
>    nativeCheckInputs = with python3.pkgs; [
> +    pytest-asyncio
>      pytestCheckHook
>    ];
>  
> +  # https://github.com/robusta-dev/krr/issues/435

Wouldn't the checks fail, though, if they were `true`? i.e:
```
error: Cannot build '/nix/store/ns8p9bda4wykj9akp52q1w4ryiisgzb4-python3.13-krr-1.28.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/1jpya7k8lnmfal6arsbqzbmg42fz8v20-python3.13-krr-1.28.0
         /nix/store/z8b7rvnafm4k2v7096g2x8j9zvs17z02-python3.13-krr-1.28.0-dist
       Last 25 log lines:
       > pytest flags: -m pytest
       > ============================= test session starts ==============================
       > platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
       > rootdir: /build/source
       > configfile: pyproject.toml
       > plugins: asyncio-1.3.0
       > asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
       > collected 35 items / 2 errors                                                  
       >
       > ==================================== ERRORS ====================================
       > ______________________ ERROR collecting tests/test_krr.py ______________________
       > tests/test_krr.py:10: in <module>
       >     runner = CliRunner(mix_stderr=False)
       >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > E   TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
       > ____________________ ERROR collecting tests/test_runner.py _____________________
       > tests/test_runner.py:7: in <module>
       >     runner = CliRunner(mix_stderr=False)
       >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > E   TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
       > =========================== short test summary info ============================
       > ERROR tests/test_krr.py - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
       > ERROR tests/test_runner.py - TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_std...
       > !!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
       > ============================== 2 errors in 0.38s ===============================
```
