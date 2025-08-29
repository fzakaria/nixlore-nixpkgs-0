From: "Asqiir" <Asqiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keymap-drawer: runtime dependency not satisfied
Date: Fri, 29 Aug 2025 20:55:26 +0000
Message-ID: <438386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438386
X-GitHub-Login: Asqiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I was trying to run `keymap-drawer`

    ❯ nix run nixpkgs\#keymap-drawer -- --help
    error: builder for '/nix/store/y5yp036ngqlfyjvsx6dm20wbkjrlz1k2-python3.13-keymap-drawer-0.22.1.drv' failed with exit code 1;
           last 25 log lines:
           > Running phase: unpackPhase
           > unpacking source archive /nix/store/cal4x5anipgc8sclhj0x0vl3jv2dfqzq-source
           > source root is source
           > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/site/showcase.svg"
           > Running phase: patchPhase
           > Running phase: updateAutotoolsGnuConfigScriptsPhase
           > Running phase: configurePhase
           > no configure script, doing nothing
           > Running phase: buildPhase
           > Executing pypaBuildPhase
           > Creating a wheel...
           > pypa build flags: --no-isolation --outdir dist/ --wheel
           > * Getting build dependencies for wheel...
           > * Building wheel...
           > Successfully built keymap_drawer-0.22.1-py3-none-any.whl
           > Finished creating a wheel...
           > /build/source/dist /build/source
           > Unpacking to: unpacked/keymap_drawer-0.22.1...OK
           > Repacking wheel as ./keymap_drawer-0.22.1-py3-none-any.whl...OK
           > /build/source
           > Finished executing pypaBuildPhase
           > Running phase: pythonRuntimeDepsCheckHook
           > Executing pythonRuntimeDepsCheck
           > Checking runtime dependencies for keymap_drawer-0.22.1-py3-none-any.whl
           >   - tree-sitter<0.25.0,>=0.24.0 not satisfied by version 0.25.0
           For full logs, run 'nix log /nix/store/y5yp036ngqlfyjvsx6dm20wbkjrlz1k2-python3.13-keymap-drawer-0.22.1.drv'.

I'm pretty sure it's not supposed to look like this.

### Steps to reproduce

Run `❯ nix run nixpkgs\#keymap-drawer -- --help`

### Expected behaviour

being shown the help menu of `keymap-drawer`

### Screenshots

_No response_

### Relevant log output
```console

```
### System metadata

    ❯ nix-shell -p nix-info --run "nix-info -m"
     - system: `"x86_64-linux"`
     - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11.20250825.3b9f00d`
     - multi-user?: `yes`
     - sandbox: `yes`
     - version: `nix-env (Lix, like Nix) 2.93.3
    System type: x86_64-linux
    Additional system types: aarch64-linux, i686-linux
    Features: gc, signed-caches
    System configuration file: /etc/nix/nix.conf

( I cut the lines below since they leak my username)

### Notify maintainers

@MattSturgeon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438386
