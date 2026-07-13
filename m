From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: whipper
Date: Mon, 13 Jul 2026 02:55:47 +0000
Message-ID: <541294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541294
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build .#whipper` in a nixpkgs checkout from the nixos-unstable branch

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337092144

### Relevant log output
```console
$ nix build .#whipper
error: Cannot build '/nix/store/gx6b2rbgg9c66va2aqw5a6v8bi5m7q19-whipper-0.10.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/5ghq00kafhis08siaa2lfk20afs9r13v-whipper-0.10.0
         /nix/store/dql71dbifk398lmrl7n1w7bajjww5jj2-whipper-0.10.0-dist
         /nix/store/hrw0n0cyq4c0iryfzyhg48729mp77df4-whipper-0.10.0-man
       Last 25 log lines:
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > whipper/__init__.py:5: in <module>
       >     from pkg_resources import (get_distribution,
       > E   ModuleNotFoundError: No module named 'pkg_resources'
       > =========================== short test summary info ============================
       > ERROR whipper/test/test_command_mblookup.py
       > ERROR whipper/test/test_common_accurip.py
       > ERROR whipper/test/test_common_common.py
       > ERROR whipper/test/test_common_config.py
       > ERROR whipper/test/test_common_directory.py
       > ERROR whipper/test/test_common_drive.py
       > ERROR whipper/test/test_common_mbngs.py
       > ERROR whipper/test/test_common_path.py
       > ERROR whipper/test/test_common_program.py
       > ERROR whipper/test/test_common_renamer.py
       > ERROR whipper/test/test_image_cue.py
       > ERROR whipper/test/test_image_table.py
       > ERROR whipper/test/test_image_toc.py
       > ERROR whipper/test/test_program_cdparanoia.py
       > ERROR whipper/test/test_program_cdrdao.py
       > ERROR whipper/test/test_program_sox.py
       > ERROR whipper/test/test_program_soxi.py
       > ERROR whipper/test/test_result_logger.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 18 errors during collection !!!!!!!!!!!!!!!!!!!
       > ============================== 18 errors in 0.14s ==============================
       For full logs, run:
         nix log /nix/store/gx6b2rbgg9c66va2aqw5a6v8bi5m7q19-whipper-0.10.0.drv
```
### Additional context

The errors are related to a deprecation in setuptools back from Python 3.12, did the default python3 get bumped? Either way, upstream has received quite a few patches since the last tagged version, so bumping to an unstable revision might be a good idea. From a quick glance over the changelog it seems like the patching steps in the derivation should be unnecessary with the latest revision.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wf10bxvk5l480zbbpsgf5by77xy7978p-source`

### Notify maintainers

@emilazy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541294
