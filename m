From: "al1h3n" <al1h3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pipx
Date: Thu, 28 May 2026 06:53:58 +0000
Message-ID: <525124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525124
X-GitHub-Login: al1h3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.05)

### Steps to reproduce

1. My configuration are in repo gitlab.com/al1h3n/molnixos
2. There's an error when building pipx in this system-module file coding.nix:
{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    gnumake gcc
    python3
    pipx # <- ERROR WHEN BUILDING THIS.
    uv # Use instead of pip in projects where you have a lot of dependencies.
    temurin-bin-8 temurin-bin-21 temurin-bin-25
    cargo nodejs-slim_22
  ];
}
3. Even with (pipx.overrideAttrs (old: { doCheck = false; })) there is same error.
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/xikfrk3imjm4w3hdlnvb2nklac3bf6d2-python3.13-pipx-1.8.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/21018y65xqqad871p2hq9k39979r2k4r-python3.13-pipx-1.8.0-dist
         /nix/store/h74ndw0dd7wvk75cs5rkww6kzdhvhlmc-python3.13-pipx-1.8.0
       Last 25 log lines:
       > E             - my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git
       > E             + my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
       > E             ?                +
       >
       > tests/test_package_specifier.py:118: AssertionError
       > ----------------------------- Captured stderr call -----------------------------
       > pipx >(_parsed_package_to_package_or_url:119): ⚠️  Ignoring environment markers (python_version < "3.8") in package
       >     specification. Use pipx options to specify this type of information.
       > pipx >(_parsed_package_to_package_or_url:139): cleaned package spec: my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
       > ------------------------------ Captured log call -------------------------------
       > WARNING  pipx.package_specifier:package_specifier.py:119 ⚠️  Ignoring environment markers (python_version < "3.8") in package
       >     specification. Use pipx options to specify this type of information.
       > INFO     pipx.package_specifier:package_specifier.py:139 cleaned package spec: my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git
       > =========================== short test summary info ============================
       > SKIPPED [2] tests/test_interpreter.py:23: Looks for Python.exe
       > SKIPPED [2] tests/test_interpreter.py:41: Looks for Python.exe
       > SKIPPED [2] tests/test_interpreter.py:59: Looks for Python.exe
       > FAILED tests/test_package_specifier.py::test_fix_package_name[nox@https://github.com/ambv/black/archive/18.9b0.zip-black-black@ https://github.com/ambv/black/archive/18.9b0.zip] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
       > FAILED tests/test_package_specifier.py::test_fix_package_name[nox[extra]@https://github.com/ambv/black/archive/18.9b0.zip-black-black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip] - AssertionError: assert 'black[extra]...ve/18.9b0.zip' == 'black[extra]...ve...
       > FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[nox@git+https://github.com/cs01/nox.git@5ea70723e9e6-nox@ git+https://github.com/cs01/nox.git@5ea70723e9e6-True] - AssertionError: assert 'nox @ git+ht...@5ea70723e9e6' == 'nox@ git+htt...@5...
       > FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black@https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
       > FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black @ https://github.com/ambv/black/archive/18.9b0.zip-black@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black @ http...ve/18.9b0.zip' == 'black@ https...ve...
       > FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[black[extra] @ https://github.com/ambv/black/archive/18.9b0.zip-black[extra]@ https://github.com/ambv/black/archive/18.9b0.zip-True] - AssertionError: assert 'black[extra]...ve/18.9b0.zip' == 'black[extra]...ve...
       > FAILED tests/test_package_specifier.py::test_parse_specifier_for_metadata[my-project[cli] @ git+ssh://git@bitbucket.org/my-company/myproject.git ; python_version<"3.8"-my-project[cli]@ git+ssh://git@bitbucket.org/my-company/myproject.git-True] - AssertionError: assert 'my-project[c...myproject.git' == 'my-project[c...my...
       > =========== 7 failed, 78 passed, 6 skipped, 265 deselected in 10.97s ===========
       For full logs, run:
         nix log /nix/store/xikfrk3imjm4w3hdlnvb2nklac3bf6d2-python3.13-pipx-1.8.0.drv
error: Cannot build '/nix/store/vqrx6289mdafsdhli13z43ijzmpyxvn9-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j74j5qixwnv8gv35wdjam3j35g1cnbyi-man-paths
error: Cannot build '/nix/store/12k59q2jlxncbm364pw4sazyppg90c7d-pipx-1.8.0_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3727vj4gfrxwy21f702bqbg6h75k4slb-pipx-1.8.0_fish-completions
error: Cannot build '/nix/store/wj32zi1svwrsl6r8vf8jhww26z4jcxjl-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q5gxaxjmgnaxi56lkkgm0bia0m8xqccx-system-path
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/a56dji7c9x0awk7lig9lcfnpsjg3bgpw-X-Restart-Triggers-polkit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lvyh85csmvyln84g2v6754ds5rq1jdr6-X-Restart-Triggers-polkit
error: Cannot build '/nix/store/31ms2rsazl9rcqfnp66wlynwvb24g8iw-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fc4ppqlir3fs03rwmll513520i03qb9d-dbus-1
error: Cannot build '/nix/store/6av72kzcgcak4gavncrqqf1x9anyccg4-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fb513sxpbbn9fzlfpn4l1218dyma5r91-etc
error: Cannot build '/nix/store/4fsc4784vwn1i12fw6xd4m08agjpm5my-nixos-system-MolniPC-26.05.20260523.64c08a7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0hlya9k1018qzv4chn5szj3c6r1kb339-nixos-system-MolniPC-26.05.20260523.64c08a7
error: Cannot build '/nix/store/xqfp9ibyccpizxphcgypnkwn68fbb1s8-system_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h5j873fa8h4n86ba5lnfzslg64jd1w96-system_fish-completions
error: Cannot build '/nix/store/08mx39jsay1vri12dkgp9nyny5y9nbrl-unit-script-mandb-start.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w1ajmqddsxi0qfvwv0qh09skid113y5x-unit-script-mandb-start
error: Build failed due to failed dependency
```
### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-cachyos, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Notify maintainers

---
@yshym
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
GitHub: https://github.com/NixOS/nixpkgs/issues/525124
