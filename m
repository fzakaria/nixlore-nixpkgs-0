From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: quarto
Date: Sat, 28 Nov 2026 21:27:13 +0000
Message-ID: <594730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594730
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Attempt to build `quarto` via `nix build .#quarto` or `nix-build -A quarto` on latest commit of `master`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ nix build .#quarto; nix build .#quarto --system x86_64-linux --max-jobs 0; nix build .#quarto --system aarch64-linux --max-jobs 0
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion failed
       at /nix/store/dibznq2lmypxba5331r50604skfb5z80-source/pkgs/by-name/qu/quarto/package.nix:65:7:
           64|       # This patch should be dropped when pandoc updates to 3.8
           65|       assert lib.versionOlder pandoc.version "3.8";
             |       ^
           66|       ./pandoc-3.7.patch

       note: trace involved the following derivations:
       derivation 'quarto-1.10.18'
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion failed
       at /nix/store/dibznq2lmypxba5331r50604skfb5z80-source/pkgs/by-name/qu/quarto/package.nix:65:7:
           64|       # This patch should be dropped when pandoc updates to 3.8
           65|       assert lib.versionOlder pandoc.version "3.8";
             |       ^
           66|       ./pandoc-3.7.patch

       note: trace involved the following derivations:
       derivation 'quarto-1.10.18'
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion failed
       at /nix/store/dibznq2lmypxba5331r50604skfb5z80-source/pkgs/by-name/qu/quarto/package.nix:65:7:
           64|       # This patch should be dropped when pandoc updates to 3.8
           65|       assert lib.versionOlder pandoc.version "3.8";
             |       ^
           66|       ./pandoc-3.7.patch

       note: trace involved the following derivations:
       derivation 'quarto-1.10.18'
```

### Additional context

Appears to be a check triggering after a pandoc version bump. `bisect` points at 

### System metadata

```
fetching path input 'path:/nix/store/xs6i9a5w079gvi789hnx9zy2w9rkrw1n-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xnn6mpsx1vw8wgv7a53vabz63wd0gg01-lix-2.95.4/share`
 - nixpkgs: `/nix/store/xs6i9a5w079gvi789hnx9zy2w9rkrw1n-source`
```

### Notify maintainers

@MrTarantoga 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/594730
