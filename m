From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel: generate-config.pl can't handle options that disappear because of later options
Date: Sat, 16 May 2026 18:37:48 +0000
Message-ID: <521048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521048
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The attached flake.nix attempts to build a custom, aggressively stripped down, Linux kernel package.  Building fails at the `linux-config` stage with these error messages:

```
error: unused option: ACPI_APEI_EINJ
error: unused option: ACPI_BUTTON
error: option not set correctly: CRYPTO_CTR (wanted 'n', got 'y')
error: option not set correctly: CRYPTO_ECB (wanted 'n', got 'y')
error: option not set correctly: CRYPTO_MANAGER (wanted 'n', got 'y')
error: option not set correctly: CRYPTO_NULL (wanted 'n', got 'y')
error: option not set correctly: NETFILTER_NETLINK_LOG (wanted 'n', got 'y')
error: option not set correctly: NF_LOG_SYSLOG (wanted 'n', got 'y')
error: unused option: PERF_EVENTS_AMD_POWER
error: unused option: PERF_EVENTS_AMD_UNCORE
error: unused option: X86_AMD_FREQ_SENSITIVITY
error: unused option: X86_MCE_AMD
error: unused option: X86_MCE_INJECT
```

There are two different problems happening at the same time: the "unused option" errors and the "option not set correctly" errors.  This bug is about the "option not set correctly" errors, which I am certain are `generate-config.pl` failing to handle the following concrete situation:

1. There is a pair of *mutually exclusive* options, `CONFIG_A` and `CONFIG_B`. `make config` prompts for `CONFIG_A` first.
2. If you answer `y` or `m` for `CONFIG_A`, `make config` will not prompt at all for `CONFIG_B`.
3. If you answer `n` for `CONFIG_A` and `y` (or `m`) for `CONFIG_B`, the generated `.config` file will not mention `CONFIG_A` at all, not even in a `# CONFIG_A is not set` marker line.

This situation produces a catch-22 for users who wish to set `CONFIG_B`:

1. If you have `A = no; B = yes;` in your `structuredExtraConfig`, `generate-config.pl` will correctly set the options, but will then barf because it does not see `# CONFIG_A is not set` in its final validation phase.
1. If you leave out `A = no;`, `generate-config.pl` will see the prompt for A first, and, lacking any override for that option, will answer `m`, causing `make config` not to prompt for B at all (and thus `generate-config.pl` will _correctly_ fail the build, because it couldn't set B)

The `structuredExtraConfig` in the attached flake includes several such cases; the most straightforward of them is `(CONFIG_)ACPI_BUTTON` vs `(CONFIG_)ACPI_TINY_POWER_BUTTON`, which exclude each other exactly as described above.  The others I have not investigated in detail but I believe it's the same general idea.

### Steps to reproduce

Run `nix build -vv --keep-failed` on this flake:

[flake.nix.txt](https://github.com/user-attachments/files/27858843/flake.nix.txt)

You should see the error messages quoted above.

### Expected behaviour

`generate-config.pl` should not barf on options that don't appear in the final `.config` when the desired value of those options is `no`.

Also, the options that are reported as "not set correctly" should actually get set as specified in the `structuredExtraConfig` - but that's probably an independent bug and I don't know where that bug is yet.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.29-gentoo, Gentoo, 2.18, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/zack/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wlpcwrjl0nk9c648fw267bafiwh9sllq-lix-2.95.2/share`
 - nixpkgs: `/nix/store/h2byxp60bh6pwjhm62mcgb6360w2kjfk-source`

### Notify maintainers

@thoughtpolice @alyssais @K900 @Ma27 @zowoq

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521048
