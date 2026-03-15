From: "ZZBaron" <ZZBaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.habanero: adding missing dependencies
Date: Sun, 15 Mar 2026 10:07:04 +0000
Message-ID: <497160.c4062700623@nixpkgs.nixlore.dev>
In-Reply-To: <497160@nixpkgs.nixlore.dev>
References: <497160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497160#issuecomment-4062700623
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review found an error, but this doesn't seem to be related to this PR
> 
> ```
> $ nix build --file /nix/store/0x14kd178jchjfcsnjkz1s48rg2r30a5-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/mikey/.cache/nixpkgs-review/pr-497160-2/nixpkgs nixpkgs-overlays=/tmp/tmpnkn1ebwg' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/mikey/.cache/nixpkgs-review/pr-497160-2/nixpkgs --argstr nixpkgs-config-path /tmp/tmp9p2jd98_.nix --argstr attrs-path /home/mikey/.cache/nixpkgs-review/pr-497160-2/attrs.nix
> warning: Ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
> error: builder for '/nix/store/z4rr2hcb9apwlp529c1jhsgrnschxi77-python3.13-symfc-1.6.0.drv' failed with exit code 1;
>        last 25 log lines:
>        > tests/utils/test_utils_O3.py: 1 warning
>        >   /nix/store/47za0cjyxlrpl24is29drk3w3k70jfzl-python3.13-spglib-2.7.0/lib/python3.13/site-packages/spglib/spg.py:354: DeprecationWarning: Set OLD_ERROR_HANDLING to false and catch the errors directly.
>        >     _set_no_error()
>        >
>        > tests/basis_sets/test_basis_sets_O2.py: 2 warnings
>        > tests/basis_sets/test_basis_sets_O3.py: 6 warnings
>        > tests/basis_sets/test_basis_sets_O4.py: 4 warnings
>        > tests/test_api.py: 1 warning
>        > tests/utils/test_cutoff_tools.py: 8 warnings
>        > tests/utils/test_permutation_tools_O2.py: 1 warning
>        > tests/utils/test_permutation_tools_O3.py: 1 warning
>        > tests/utils/test_translation_tools_O2.py: 1 warning
>        > tests/utils/test_translation_tools_O3.py: 1 warning
>        > tests/utils/test_utils_O3.py: 1 warning
>        >   /nix/store/47za0cjyxlrpl24is29drk3w3k70jfzl-python3.13-spglib-2.7.0/lib/python3.13/site-packages/spglib/reduce.py:131: DeprecationWarning: Set OLD_ERROR_HANDLING to false and catch the errors directly.
>        >     _set_no_error()
>        >
>        > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
>        > =========================== short test summary info ============================
>        > FAILED tests/utils/test_utils.py::test_compute_sg_permutations - ModuleNotFoundError: No module named 'spglib.spglib'
>        > FAILED tests/utils/test_utils.py::test_compute_sg_permutations_compare_stable - ModuleNotFoundError: No module named 'spglib.spglib'
>        > FAILED tests/utils/test_utils.py::test_compute_sg_permutations_compare_stable_nacl - ModuleNotFoundError: No module named 'spglib.spglib'
>        > FAILED tests/utils/test_utils.py::test_compute_sg_permutations_compare_stable_sio2 - ModuleNotFoundError: No module named 'spglib.spglib'
>        > FAILED tests/utils/test_utils.py::test_compute_sg_permutations_compare_stable_baal2o4 - ModuleNotFoundError: No module named 'spglib.spglib'
>        > ================= 5 failed, 69 passed, 100 warnings in 32.56s ==================
>        For full logs, run 'nix log /nix/store/z4rr2hcb9apwlp529c1jhsgrnschxi77-python3.13-symfc-1.6.0.drv'.
> error: 1 dependencies of derivation '/nix/store/4svak5rmr5yxz2x6cjqyl1r7s9b3zxzl-python3.13-phonopy-2.47.1.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/asy82fsm255x2k352jgljl0jzs071i03-python3.13-atomman-1.5.2.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/8dac4zp5hslzpsybrk0fyn2lkjz1q03w-review-shell.drv' failed to build
> 
> Link to currently reviewing PR:
> https://github.com/NixOS/nixpkgs/pull/497160
> --------- Report for 'x86_64-linux' ---------
> 2 packages failed to build:
> python313Packages.atomman python313Packages.atomman.dist
> 
> 10 packages built:
> papis papis.dist python313Packages.habanero python313Packages.habanero.dist python313Packages.potentials python313Packages.potentials.dist python314Packages.habanero python314Packages.habanero.dist python314Packages.potentials python314Packages.potentials.dist
> ```

This seems to be a [problem](https://www.mail-archive.com/debian-bugs-rc%40lists.debian.org/msg744548.html) with symfc v1.6.0.
