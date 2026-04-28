From: "martinhamel" <martinhamel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.cli-helpers: test assertion failure on python3.13 (breaks pgcli)
Date: Tue, 28 Apr 2026 18:27:50 +0000
Message-ID: <514500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514500
X-GitHub-Login: martinhamel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

### Describe the bug
When trying to build `pgcli` (which depends on `python3Packages.cli-helpers`) on the `nixos-unstable` channel, the build fails during the test phase of `cli-helpers`. 

The failure happens on Python 3.13. It seems to be related to ANSI color formatting in the `test_style_output` test.

### Steps To Reproduce
Run:
`nix build nixpkgs#pgcli` or try to install `pgcli` on a flake using the unstable branch.

### Expected behavior
The package should build successfully, or the failing test should be disabled (`doCheck = false`) for Python 3.13 if it's purely a test environment issue.

### Additional context
**Error log snippet:**
```text
> tests/tabular_output/test_preprocessors.py:277: AssertionError
> =========================== short test summary info ============================
> FAILED tests/tabular_output/test_preprocessors.py::test_style_output - AssertionError: assert (
> FAILED tests/tabular_output/test_preprocessors.py::test_style_output_with_newlines - AssertionE
> FAILED tests/tabular_output/test_preprocessors.py::test_style_output_custom_tokens - AssertionE
> =================== 3 failed, 80 passed, 4 skipped in 0.21s ====================

### Steps to reproduce

- add pgcli to the package list
- sudo nixos-rebuild switch --flake /etc/nixos#nixos

• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/0726a0ecb6d4e08f6adced58726b95db924cef57?narHash=sha256-EHq1/OX139R1RvBzOJ0aMR
  → 'github:NixOS/nixpkgs/1c3fe55ad329cbcb28471bb30f05c9827f724c76?narHash=sha256-bxrdOn8SCOv8tN4JbTF/TX
martin@nixos ~/d/pictaccio-main> sudo nixos-rebuild switch --flake /etc/nixos#nixos
building the system configuration...
error: Cannot build '/nix/store/wran7hgy5p6cp24zc1l8hxfvnfsiiqgc-python3.13-cli-helpers-2.10.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3mm9gm6jm0cbsqpwgf5vm321zs67vmf4-python3.13-cli-helpers-2.10.0
         /nix/store/dz7anhwzhmlqx1fcn5nsdm2r8cls8gkp-python3.13-cli-helpers-2.10.0-dist
       Last 25 log lines:
       >             ["\x1b[38;5;10ma\x1b[39m", "\x1b[38;5;10mb\x1b[39m"],
       >         ]
       >
       >         output = style_output(
       >             data,
       >             headers,
       >             style=CliStyle,
       >             header_token=Token.Results.Headers,
       >             odd_row_token=Token.Results.OddRows,
       >             even_row_token=Token.Results.EvenRows,
       >         )
       >
       > >       assert (expected_data, expected_headers) == (list(output[0]), output[1])
       > E       AssertionError: assert ([['\x1b[38;5...\x1b[39;00m']) == ([['\x1b[38;5...\x1b[39;00m'])
       > E
       > E         At index 0 diff: [['\x1b[38;5;233;48;5;7m1\x1b[39;49m', '\x1b[38;5;233;48;5;7m2\x1b[3
       > E
       > E         ...Full output truncated (2 lines hidden), use '-vv' to show
       >
       > tests/tabular_output/test_preprocessors.py:277: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/tabular_output/test_preprocessors.py::test_style_output - AssertionError: assert (
       > FAILED tests/tabular_output/test_preprocessors.py::test_style_output_with_newlines - AssertionE
       > FAILED tests/tabular_output/test_preprocessors.py::test_style_output_custom_tokens - AssertionE
       > =================== 3 failed, 80 passed, 4 skipped in 0.32s ====================
       For full logs, run:
         nix log /nix/store/wran7hgy5p6cp24zc1l8hxfvnfsiiqgc-python3.13-cli-helpers-2.10.0.drv
error: Cannot build '/nix/store/vgjk96mzrs7nlffb7f4hax65i6lpkza9-python3.13-pgcli-4.4.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/098c4hvw824356jnpglbnlchgpxhp279-python3.13-pgcli-4.4.0-dist
         /nix/store/3msvhryf95kfvmdz8zvgiaiqcsba6svq-python3.13-pgcli-4.4.0
error: Build failed due to failed dependency
error: Cannot build '/nix/store/7mzdr3kqprghh69sg20vj3vb9mzhgf2f-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0dn0rwiyn4xky0rh200anndxnisfc0xm-home-manager-path
error: Cannot build '/nix/store/8xsih8wd4lfnk512lhwxc0p3qd830nw5-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/730hlpwmhmjkihpsza7wm77mriqq9gfw-man-paths
error: Cannot build '/nix/store/b4638bj0qljvrfws6ldw1cc9wkpifc3n-pgcli-4.4.0-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/38fcg6awlrwwrwmqni6rhfpaha1crfxw-pgcli-4.4.0-fish-completions
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/5xzksawyww09yxsrvh3fazj3q2l69wds-hm_fontconfigconf.d10hmfonts.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4jysigbs3xkq59fkab7vryx6255xyp04-hm_fontconfigconf.d10hmfonts.conf
error: Cannot build '/nix/store/a6804sbjxkxmx39pdfsbbdzhgldc05y6-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5grjpr0bra1lgi4ymrymgqvv6bbmyn39-home-manager-generation
error: Cannot build '/nix/store/qfn64ariw1kspaw0kark644ixgawdiwp-man-cache.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k3kl268zjwp181qc0kkpiwj5rmi6h32c-man-cache
error: Cannot build '/nix/store/dxbsiqfwgpbs54pfilg5k3iycw51g4zw-martin-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cjnjj8igambri2bm1cll5a8za1pairiw-martin-fish-completions
error: Cannot build '/nix/store/ksw20sqr713xjy5vzmz38bgl8a5hma83-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f1vb9px4ifaabd52dkcrc5yrlvdqv31x-user-environment
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/mwz68ai8a0lpm81azlhpc4d200afzsv1-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/anjfyy0n93w1fh7anlblarnl0f7xx8v8-etc
error: Cannot build '/nix/store/yn2f11njv89fdb1fvqf43si7rs5hnnsb-unit-home-manager-martin.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z6fwvihjy0s2i2m7q19zwymsxzikhjsx-unit-home-manager-martin.service
error: Build failed due to failed dependency
error: Cannot build '/nix/store/fxg4kg89ccw79ggvp6f6s4rm42pgk1rx-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s79dxbxdp4x4pxla44yv546ps3srrrq7-activate
error: Cannot build '/nix/store/j0m7xpx03njgfly2712xqkzqjh1i17qd-nixos-system-nixos-26.05.20260427.1c3fe55.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x9l4x2j4v7yrl9yiyfxmrxdlgjzq5kf4-nixos-system-nixos-26.05.20260427.1c3fe55
error: Build failed due to failed dependency
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

### Expected behaviour

I expect pgcli to be installed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

martin@nixos ~/d/pictaccio-main [1]> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24, NixOS, 26.05 (Yarara), 26.05.20260422.0726a0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/75bkaivfbwq3x8cs7155hag7hs1chjcx-source`

### Notify maintainers



**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514500
