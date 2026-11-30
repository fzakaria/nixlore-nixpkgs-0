From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.pandoc: build failure on sandboxed `aarch64-darwin`
Date: Mon, 30 Nov 2026 03:43:29 +0000
Message-ID: <595355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595355
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

`haskellPackages.pandoc` fails to build with the sandbox enabled on `aarch64-darwin`: https://gist.github.com/al3xtjames/dc0c4e51de634214189149eee6981d3e#file-pandoc-3-11-drv-log-L2338-L2355

This might be because of: https://github.com/NixOS/nixpkgs/blob/ddd3346869d88e86d2a7ff9893f1fc0b530ef7dd/pkgs/development/haskell-modules/configuration-darwin.nix#L66-L76

### Steps to reproduce

1. Set `sandbox = relaxed` or `sandbox = enabled` in /etc/nix/nix.conf.
2. Run `nix build github:NixOS/nixpkgs/nixpkgs-unstable#haskellPackages.pandoc`

### Expected behaviour

The build should have succeeded.

### Screenshots

_No response_

### Relevant log output
```console
7099.md
      #1:                                                                                      OK (0.10s)
      #2:                                                                                      FAIL (0.12s)
        --- test/command/7099.md
        +++ pandoc -f html -t native --verbose
        +   2 2> test-pandoc: Uncaught exception ghc-internal:GHC.Internal.IO.Exception.IOException:
        +   3 2>
        +   4 2> /usr/bin/security: createProcess: posix_spawnp: permission denied (Operation not permitted)
        +   5 2>
        +   6 2> While handling createProcess: posix_spawnp: permission denied (Operation not permitted)
        +   7 2>
        +   8 2> HasCallStack backtrace:
        +   9 2>   ioError, called at libraries/process/System/Process/Common.hs:240:16 in process-1.6.30.0-5e09:System.Process.Common
        +  10 2>
        +  11 => 1
        -   2 2> [WARNING] Could not fetch resource h:invalid@url: Could not fetch h:invalid@url
        -   3 2>   InvalidUrlException "h:invalid@url" "Invalid scheme"
        -   4 2> [INFO] Skipped '<iframe src="h:invalid@url"></iframe>' at input line 1 column 29
        -   5 []

        Use -p '/7099.md.#2/' to rerun this test only.
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/alex/.config/nix/nix.conf:/Users/alex/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/alex/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0bankbznpib9lb3ipcwc412nckrik72g-lix-2.96.0/share`
 - nixpkgs: `/nix/store/7l4xxa8yv9fdh1nizcb533kyqpzz8x7n-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers
@maralorn
@sternenseemann

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595355
