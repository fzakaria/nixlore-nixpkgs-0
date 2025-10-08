From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wafw00f
Date: Wed, 08 Oct 2025 00:40:03 +0000
Message-ID: <449737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449737
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- use latest nixos-unstable
- try and build wafw00f
- fails installCheckPhase phase due to `No module named 'pytest'`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309207993

### Relevant log output
```console
error: Cannot build '/nix/store/5plg1hd4qvsbgxjccn853z2m1rir6saa-python3.13-pluginbase-1.0.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8k8rn4xsn32215kqv18vcihlwhgqp219-python3.13-pluginbase-1.0.1
         /nix/store/dpp6yzdag9ra8r9ajmkhw70fp39hc3yx-python3.13-pluginbase-1.0.1-dist
       Last 20 log lines:
       > Successfully installed pluginbase-1.0.1-py3-none-any.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/8k8rn4xsn32215kqv18vcihlwhgqp219-python3.13-pluginbase-1.0.1
       > checking for references to /build/ in /nix/store/8k8rn4xsn32215kqv18vcihlwhgqp219-python3.13-pluginbase-1.0.1...
       > patching script interpreter paths in /nix/store/8k8rn4xsn32215kqv18vcihlwhgqp219-python3.13-pluginbase-1.0.1
       > stripping (with command strip and flags -S -p) in  /nix/store/8k8rn4xsn32215kqv18vcihlwhgqp219-python3.13-pluginbase-1.0.1/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/dpp6yzdag9ra8r9ajmkhw70fp39hc3yx-python3.13-pluginbase-1.0.1-dist
       > checking for references to /build/ in /nix/store/dpp6yzdag9ra8r9ajmkhw70fp39hc3yx-python3.13-pluginbase-1.0.1-dist...
       > patching script interpreter paths in /nix/store/dpp6yzdag9ra8r9ajmkhw70fp39hc3yx-python3.13-pluginbase-1.0.1-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > Traceback (most recent call last):
       >   File "/nix/store/d6y9727qjl6j7di0298hyrnx9ns5dnpb-python3.13-pytest-8.4.1/bin/pytest", line 5, in <module>
       >     from pytest import console_main
       > ModuleNotFoundError: No module named 'pytest'
       For full logs, run:
         nix log /nix/store/5plg1hd4qvsbgxjccn853z2m1rir6saa-python3.13-pluginbase-1.0.1.drv
error: Cannot build '/nix/store/87vxmskw5h4njq2w40x7j8n9hwiks0mx-wafw00f-2.3.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3vyinvc8b4iykzcvg041hsj88v5903n7-wafw00f-2.3.2
         /nix/store/d4k7zwc53vyfkyxhw0k1d8vwwvh9y1jr-wafw00f-2.3.2-dist
```
### Additional context

_No response_

### System metadata
```bash
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-xanmod1, Red Flake, rolling, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source`
```
### Notify maintainers

@fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449737
