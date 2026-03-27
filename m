From: "jaysonsantos" <jaysonsantos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: direnv: fails to build on macOS (Darwin) due to CGO mismatch with external linking
Date: Fri, 27 Mar 2026 12:48:04 +0000
Message-ID: <504092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504092
X-GitHub-Login: jaysonsantos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Error:
-linkmode=external requires external (cgo) linking, but cgo is not enabled



### Steps to reproduce

nix-env -iA nixpkgs.direnv


### Expected behaviour

direnv gets installed

### Screenshots

_No response_

### Relevant log output

```console
nix-env -iA nixpkgs.direnv
installing 'direnv-2.37.1'
this derivation will be built:
  /nix/store/6502yavrjbrpi7drfyhb03dslmx7zvwj-direnv-2.37.1.drv
building '/nix/store/6502yavrjbrpi7drfyhb03dslmx7zvwj-direnv-2.37.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/p8ywg6cpcln89lfcd8msn7sqvsajzy60-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
go build -ldflags '-linkmode=external -X main.bashPath=/nix/store/my9bsdsfxcaxkb400i4xvvh1ahb8pybs-bash-interactive-5.3p9/bin/bash' -o direnv
-linkmode=external requires external (cgo) linking, but cgo is not enabled
make: *** [GNUmakefile:68: direnv] Error 1
error: builder for '/nix/store/6502yavrjbrpi7drfyhb03dslmx7zvwj-direnv-2.37.1.drv' failed with exit code 2;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/p8ywg6cpcln89lfcd8msn7sqvsajzy60-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > go build -ldflags '-linkmode=external -X main.bashPath=/nix/store/my9bsdsfxcaxkb400i4xvvh1ahb8pybs-bash-interactive-5.3p9/bin/bash' -o direnv
       > -linkmode=external requires external (cgo) linking, but cgo is not enabled
       > make: *** [GNUmakefile:68: direnv] Error 1
       For full logs, run:
              nix log /nix/store/6502yavrjbrpi7drfyhb03dslmx7zvwj-direnv-2.37.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/jayson.reis/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gxpdrn2sw1xpymxmsrxc7c706b7higws-lix-2.94.0/share`
 - nixpkgs: `/Users/jayson.reis/.nix-defexpr/channels/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers


@domenkozar @sandydoo 

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504092
