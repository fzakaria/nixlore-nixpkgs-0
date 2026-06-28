From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onlykey-agent
Date: Sun, 28 Jun 2026 03:16:00 +0000
Message-ID: <536185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536185
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build nixpkgs#onlykey-agent` on x86.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/w2cjrycy79fqn25n55rlyaf66rmfnmxc-python3.13-libagent-1.0.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/d8361ph5nwjd591as2aj957b20v1byap-python3.13-libagent-1.0.6
         /nix/store/gykxklrm0qvkcwlryshlgq9cks2fzxl8-python3.13-libagent-1.0.6-dist
       Last 25 log lines:
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/d8361ph5nwjd591as2aj957b20v1byap-python3.13-libagent-1.0.6
       > checking for references to /build/ in /nix/store/d8361ph5nwjd591as2aj957b20v1byap-python3.13-libagent-1.0.6...
       > patching script interpreter paths in /nix/store/d8361ph5nwjd591as2aj957b20v1byap-python3.13-libagent-1.0.6
       > stripping (with command strip and flags -S -p) in  /nix/store/d8361ph5nwjd591as2aj957b20v1byap-python3.13-libagent-1.0.6/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/gykxklrm0qvkcwlryshlgq9cks2fzxl8-python3.13-libagent-1.0.6-dist
       > checking for references to /build/ in /nix/store/gykxklrm0qvkcwlryshlgq9cks2fzxl8-python3.13-libagent-1.0.6-dist...
       > patching script interpreter paths in /nix/store/gykxklrm0qvkcwlryshlgq9cks2fzxl8-python3.13-libagent-1.0.6-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: pythonCatchConflictsPhase
       > Found duplicated packages in closure for dependency 'bech32':
       >   bech32 1.2.0 (/nix/store/c88xpc8f09b5rh7ivdwnx7v8b8nnzqsl-python3.13-bech32-1.2.0)
       >     dependency chain:
       >       this derivation: /nix/store/d8361ph5nwjd591as2aj957b20v1byap-python3.13-libagent-1.0.6
       >       ...depending on: /nix/store/c88xpc8f09b5rh7ivdwnx7v8b8nnzqsl-python3.13-bech32-1.2.0
       >   bech32 1.2.0 (/nix/store/vpfibg12m10p3zdg48il6cpl07fliblp-python3.13-bech32-1.2.0)
       >     dependency chain:
       >       this derivation: /nix/store/d8361ph5nwjd591as2aj957b20v1byap-python3.13-libagent-1.0.6
       >       ...depending on: /nix/store/vpfibg12m10p3zdg48il6cpl07fliblp-python3.13-bech32-1.2.0
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run:
         nix log /nix/store/w2cjrycy79fqn25n55rlyaf66rmfnmxc-python3.13-libagent-1.0.6.drv
error: Cannot build '/nix/store/khzvl9c9wpqd8dy15y481aninhxbryzp-onlykey-agent-1.1.15.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qqw8mwjpixra05rl3a4pa0xqxbpbna5y-onlykey-agent-1.1.15-dist
         /nix/store/z59vicqph9vy2wn585l57qhr7vi5sr2k-onlykey-agent-1.1.15
error: Build failed due to failed dependency
```

### Additional context

`libagent` and `bech32` build fine on their own.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/536185
