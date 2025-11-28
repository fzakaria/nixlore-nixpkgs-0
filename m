From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.sentencepiece 02.1: dependent packages fail with Error 139 on Darwin (checkPhase/importsCheckPhase)
Date: Fri, 28 Nov 2025 23:22:24 +0000
Message-ID: <466092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466092
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Specifying `python3Packages.sentencetools` as a dependency causes a segfault on darwin in `pythonImportsCheckPhase`. It also fails under some circumstances when called from a test.



### Steps to reproduce

1. On Darwin, run: `nix-build -A python3Packages.gguf`
2. Observe:
```sh
       > /nix/store/kndkyd1azzqfsab9dxy0gv6xbjqfsj9n-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 45643 Segmentation fault: 11     ( cd "$pythonImportsCheckOutput" && /nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
```
3. The same happens with all of the following packages:
```sh
┃    ├─ ⚠ python3.13-mistral-common-1.8.5 failed with exit code 139 after ⏱ 43s in pytestCheckPhase
┃    ├─ ⚠ python3.12-mistral-common-1.8.5 failed with exit code 139 after ⏱ 29s in pytestCheckPhase
┃    ├─ ⚠ python3.12-pytorch-tokenizers-1.0.1 failed with exit code 139 after ⏱ 9m20s in pythonImportsCheckPhase
┃    ├─ ⚠ python3.12-speechbrain-1.0.3 failed with exit code 139 after ⏱ 52s in pythonImportsCheckPhase
┃    ├─ ⚠ python3.12-gguf-0.17.1 failed with exit code 139 after ⏱ 4s in pythonImportsCheckPhase
┃    ├─ ⚠ python3.13-speechbrain-1.0.3 failed with exit code 139 after ⏱ 20s in pythonImportsCheckPhase
┃    ├─ ⚠ python3.13-pytorch-tokenizers-1.0.1 failed with exit code 139 after ⏱ 2m26s in pythonImportsCheckPhase
┃    ├─ ⚠ python3.13-torchtune-0.6.1 failed with exit code 139 after ⏱ 11s in pythonImportsCheckPhase
┃    ├─ ⚠ python3.13-gguf-0.17.1 failed with exit code 139 after ⏱ 2s in pythonImportsCheckPhase
```

### Expected behaviour

Dependent package should build without a problem on Darwin

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Note that 4. Building `python3Packages.torchtune` ends with:
```sh
       > Check whether the following modules can be imported: torchtune
       > W1128 23:13:16.896000 48314 torch/distributed/elastic/multiprocessing/redirects.py:29] NOTE: Redirects are currently not supported in Windows or MacOs.
       > /nix/store/kndkyd1azzqfsab9dxy0gv6xbjqfsj9n-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 48314 Segmentation fault: 11     ( cd "$pythonImportsCheckOutput" && /nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
```

Which may point to https://github.com/google/sentencepiece/issues/1145 and https://github.com/google/sentencepiece/issues/1150

The first issue suggests that SWIG 4.3.1 is the source of the crash (when emitting a warning) and that the "yet unreleased" SWIG (4.4.0) fixes it. UPDATE: Upgrading to SWIG 4.4.0 did not seem to help.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/seclark/.config/nix/nix.conf:/Users/seclark/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/seclark/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/nn4n3kxk5vsq1ph1mir4jj6cp8260qcc-lix-2.93.3/share`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/26wc3g7n8x5pnhlpsmkbxqf732kp4d9n-source`

### Notify maintainers

@pashashocky (sentencepiece)
@orivej (for swig)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466092
