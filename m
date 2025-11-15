From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 20:43:50 +0000
Message-ID: <461884.c3536872035@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3536872035
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# python.withPackages primary interpreter fails to see env site-packages on cross builds after PR #442540 (python: fix venv creation)

Summary:
After PR #442540 introduced special-casing of the primary Python wrapper (removing NIX_PYTHONPATH/NIX_PYTHONPREFIX/NIX_PYTHONEXECUTABLE from the main interpreter wrapper), python3.withPackages environments built with --eval-system x86_64-linux (on a different host arch via Rosetta) can no longer import packages added to the environment (e.g. requests). Native builds still work.

Reproduction:
1. Native (works):
    ```sh
    $ nix-build -E 'with import ./. {}; python3.withPackages (ps: [ ps.requests ])'
    /nix/store/2idddl847vbppmjazpwgm6xvx5v121k9-python3-3.13.9-env
    $ result/bin/python -c "import sys; print(sys.executable, sys.prefix)"
    /home/builder/nixpkgs/result/bin/python /home/builder/nixpkgs/result
    ```
2. Cross (fails):
    ```sh
    $ nix-build --eval-system x86_64-linux -E 'with import ./. {}; python3.withPackages (ps: [ ps.requests ])'
    /nix/store/lb066idmg8hjkfr3p8klz4aym4vpvsy2-python3-3.13.9-env
    $ result/bin/python -c "import sys; print(sys.executable, sys.prefix); import requests"
    /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13 /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
    Traceback (most recent call last):
      File "<string>", line 1, in <module>
        import sys; print(sys.executable, sys.prefix); import requests
                                                       ^^^^^^^^^^^^^^^
    ModuleNotFoundError: No module named 'requests'
    ```
Runtime differences (cross vs native):
- Native: sys.executable and sys.prefix point to the env store path; env site-packages appears on sys.path.
- Cross: sys.executable and sys.prefix point to base interpreter store path; env site-packages absent.
- Injecting NIX_PYTHONPATH manually: env NIX_PYTHONPATH=/nix/store/<env>/lib/python3.13/site-packages fixes imports (requests loads), confirming sitecustomize relies on these vars.

Cause:
Primary interpreter wrapper now omits NIX_PYTHONPATH (and related vars) relying solely on CPython prefix inference. Under cross builds that inference chooses the base interpreter prefix, not the env root, so env site-packages symlinks are never added to sys.path.

Historical behavior:
Before PR #442540 all executables (including python itself) exported NIX_PYTHONPATH/NIX_PYTHONPREFIX/NIX_PYTHONEXECUTABLE, making path augmentation independent of prefix inference.

Impact:
Breaks python.withPackages usage for cross (eval-system) builds; environment no longer usable for imports unless secondary wrappers are used or NIX_PYTHONPATH is set manually.
