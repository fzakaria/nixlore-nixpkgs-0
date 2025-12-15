From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 23:08:30 +0000
Message-ID: <470777.rc2621143190@nixpkgs.nixlore.dev>
In-Reply-To: <470777.rc2620862898@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.rc2620862898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2621143190
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polling/default.nix b/pkgs/development/python-modules/polling/default.nix
> @@ -1,37 +1,36 @@
> [...]
>  
> -  pythonImportsCheck = [ "polling" ];
> -
> -  nativeCheckInputs = [
> +  propagatedBuildInputs = [
>      mock
> -    pytestCheckHook
> +    pytest

There aren't any tests to run so it fails

```
python3.12-polling> ============================ no tests ran in 0.00s =============================
error: Cannot build '/nix/store/wxphlbph84fpidq98l9s5hrwzqks93xb-python3.12-polling-0.3.0.drv'.
       Reason: builder failed with exit code 5.
       Output paths:
         /nix/store/37jlklwxrmm8dkrvc5swmic59n3nfbv9-python3.12-polling-0.3.0
         /nix/store/a3haw4zlcrw00rbax9pl1hr7l8xkdca0-python3.12-polling-0.3.0-dist
       Last 25 log lines:
       > shrinking RPATHs of ELF executables and libraries in /nix/store/37jlklwxrmm8dkrvc5swmic59n3nfbv9-python3.12-polling-0.3.0
       > checking for references to /build/ in /nix/store/37jlklwxrmm8dkrvc5swmic59n3nfbv9-python3.12-polling-0.3.0...
       > patching script interpreter paths in /nix/store/37jlklwxrmm8dkrvc5swmic59n3nfbv9-python3.12-polling-0.3.0
       > stripping (with command strip and flags -S -p) in  /nix/store/37jlklwxrmm8dkrvc5swmic59n3nfbv9-python3.12-polling-0.3.0/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/a3haw4zlcrw00rbax9pl1hr7l8xkdca0-python3.12-polling-0.3.0-dist
       > checking for references to /build/ in /nix/store/a3haw4zlcrw00rbax9pl1hr7l8xkdca0-python3.12-polling-0.3.0-dist...
       > patching script interpreter paths in /nix/store/a3haw4zlcrw00rbax9pl1hr7l8xkdca0-python3.12-polling-0.3.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: polling
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest
       > ============================= test session starts ==============================
       > platform linux -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
       > rootdir: /build/polling-0.3.0
       > collected 0 items
       >
       > ============================ no tests ran in 0.00s =============================
       For full logs, run:
         nix log /nix/store/wxphlbph84fpidq98l9s5hrwzqks93xb-python3.12-polling-0.3.0.drv
         ```
