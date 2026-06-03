From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `llvmPackages.bintools`: `llvm-objcopy` hangs in dyld startup on aarch64-darwin
Date: Wed, 03 Jun 2026 15:03:17 +0000
Message-ID: <527614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527614
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

On `aarch64-darwin`, `llvm-objcopy` appears to hang before reaching `main`. This breaks Darwin stdenv stripping because `strip` resolves through:

```text
cctools-binutils-darwin .../bin/strip
  -> llvm-21.1.8/bin/llvm-strip
  -> llvm-objcopy
```

Observed failure:

```text
stripping (with command strip and flags -S) in /nix/store/...-yazelix_zellij_bar_tools-0.1.0/bin
xargs: strip: terminated by signal 9
```

The package build/check/install succeeded; only `fixupPhase` stripping failed.

### Steps to reproduce

1. build a derivation whose `fixupPhase` strips a Mach-O binary. In my case this was `yazelix_zellij_bar_tools-0.1.0` from a Home Manager generation.
2. Copy the installed binary out of the failed output:

   ```sh
   cp /nix/store/...-yazelix_zellij_bar_tools-0.1.0/bin/yazelix_zellij_bar_widget /tmp/yazelix_zellij_bar_widget
   ```

3. system strip succeeds:

   ```sh
   /usr/bin/strip -S /tmp/yazelix_zellij_bar_widget
   ```

4. Nixpkgs strip hangs on the same binary:

   ```sh
   /nix/store/...-cctools-binutils-darwin-1010.6/bin/strip -S /tmp/yazelix_zellij_bar_widget
   ```

5. This also hangs:

   ```sh
   /nix/store/...-llvm-21.1.8/bin/llvm-objcopy --version
   ```

### Expected behaviour

`llvm-objcopy --version` should start and exit normally. Darwin stdenv `strip` should not hang or fail during `fixupPhase` on a normal Mach-O executable.

### Screenshots

_No response_

### Relevant log output

```console
stripping (with command strip and flags -S) in /nix/store/...-yazelix_zellij_bar_tools-0.1.0/bin
xargs: strip: terminated by signal 9


Sampling the hanging process:


Process: llvm-objcopy
Physical footprint: 128K
Call graph:
  Main Thread
    _dyld_start


No matching unified-log entry was found for code-signing rejection, dyld library-load failure, or memory-pressure kill.
```

### Additional context

- `strip -> llvm-objcopy` appears intentional: https://github.com/NixOS/nixpkgs/pull/345691
- Rust/Darwin now routes to Nix `llvm-strip`: https://github.com/NixOS/nixpkgs/pull/362388
- Similar Darwin strip failures: https://github.com/NixOS/nixpkgs/issues/375962, https://github.com/NixOS/nixpkgs/pull/501797

Automation disclosure: this issue draft was prepared with help from Codex and manually reviewed antedated by me before submission.

### System metadata

```console
system: "aarch64-darwin"
host os: Darwin 25.5.0, macOS 26.5 (25F71)
multi-user?: yes
nix: Lix 2.95.2
nix-darwin?: yes
nixpkgs: unstable-small nixos-26.11pre1009235.9ad99deda7c3
llvm: 21.1.8
cctools-binutils-darwin: 1010.6
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@RossComputerGuy @alyssais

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527614
