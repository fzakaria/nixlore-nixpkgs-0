From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_zen: installs vmlinuz instead of bzImage on x86_64-linux
Date: Fri, 26 Jun 2026 22:52:31 +0000
Message-ID: <535850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535850
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Nixpkgs version

- Unstable (26.11)

## Describe the bug

`linuxPackages_zen.kernel` at nixpkgs revision `e73de5be04e0eff4190a1432b946d469c794e7b4` builds successfully, but the main kernel output contains `vmlinuz` instead of the `bzImage` file that the NixOS system builder expects on x86_64-linux.

This causes NixOS system builds using `boot.kernelPackages = pkgs.linuxPackages_zen;` to fail when the configured boot-loader kernel filename is `bzImage`, as it is on my x86_64-linux system:

```console
The bootloader cannot find the proper kernel image.
(Expecting /nix/store/705vlldfg4xbvhlxhiqag64wxb47zfcb-linux-zen-7.0.12/bzImage)
```

The same `linux-zen-7.0.12` package version at earlier nixpkgs revision `567a49d1913ce81ac6e9582e3553dd90a955875f` produced `bzImage` as expected.

## Steps to reproduce

1. Build the current unstable `linuxPackages_zen.kernel`:

   ```console
   $ nix build --extra-experimental-features 'nix-command flakes' --no-link --print-out-paths github:NixOS/nixpkgs/e73de5be04e0eff4190a1432b946d469c794e7b4#legacyPackages.x86_64-linux.linuxPackages_zen.kernel
   /nix/store/705vlldfg4xbvhlxhiqag64wxb47zfcb-linux-zen-7.0.12
   ```

2. Inspect the output:

   ```console
   $ ls -1 /nix/store/705vlldfg4xbvhlxhiqag64wxb47zfcb-linux-zen-7.0.12
   System.map
   vmlinuz
   ```

3. Compare with the previous working nixpkgs revision:

   ```console
   $ nix build --extra-experimental-features 'nix-command flakes' --no-link --print-out-paths github:NixOS/nixpkgs/567a49d1913ce81ac6e9582e3553dd90a955875f#legacyPackages.x86_64-linux.linuxPackages_zen.kernel
   /nix/store/1zlby7rz77g3lkzz1mmlx16xc1k3rmwd-linux-zen-7.0.12

   $ ls -1 /nix/store/1zlby7rz77g3lkzz1mmlx16xc1k3rmwd-linux-zen-7.0.12
   System.map
   bzImage
   ```

4. Use `linuxPackages_zen` as the NixOS kernel package set on x86_64-linux:

   ```nix
   {
     boot.kernelPackages = pkgs.linuxPackages_zen;
   }
   ```

5. Build the NixOS system toplevel.

## Expected behaviour

`linuxPackages_zen.kernel` should install the bootable x86_64 kernel image at:

```text
$out/bzImage
```

so that NixOS can build a system toplevel with `boot.kernelPackages = pkgs.linuxPackages_zen;`.

## Screenshots

No response

## Relevant log output

```console
error: Cannot build '/nix/store/gx4idmwsbpjfpi8xrgk6cpi7hdmc3yrr-nixos-system-UnSpecialSnowflake-26.11.20260626.e73de5b.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/w3aydm8yk5fh65lxm2livdamm1z61kl6-nixos-system-UnSpecialSnowflake-26.11.20260626.e73de5b
       Last 3 log lines:
       > structuredAttrs is enabled
       > The bootloader cannot find the proper kernel image.
       > (Expecting /nix/store/705vlldfg4xbvhlxhiqag64wxb47zfcb-linux-zen-7.0.12/bzImage)
```

## Additional context

This does not appear to be caused by a local NixOS configuration override:

- The direct package build at `github:NixOS/nixpkgs/e73de5be04e0eff4190a1432b946d469c794e7b4#legacyPackages.x86_64-linux.linuxPackages_zen.kernel` produces an output containing `vmlinuz` and no `bzImage`.
- The previous revision `567a49d1913ce81ac6e9582e3553dd90a955875f` produces `bzImage` for the same `linux-zen-7.0.12` version.
- Hydra build `332808507` for `nixos/unstable:nixpkgs.linuxPackages_zen.kernel.x86_64-linux` succeeded and reports the same main output path:

  ```text
  /nix/store/705vlldfg4xbvhlxhiqag64wxb47zfcb-linux-zen-7.0.12
  ```

Hydra job:

```text
https://hydra.nixos.org/build/332808507
```

One possible lead: this may be related to the kernel install path falling through to `arch/x86/boot/install.sh`, which hardcodes writing the image as `vmlinuz`, instead of the nixpkgs-provided `~/bin/installkernel` hook that preserves/copies `arch/x86/boot/bzImage` to `$out/bzImage`.

A packaging-side workaround might be to create `$out/bzImage` from `$out/vmlinuz` when the latter exists and the former does not, but the cleaner fix may be ensuring the x86 install path uses the nixpkgs install hook or otherwise installs the built image with the expected `bzImage` name.

The system metadata below shows my current host kernel as `xanmod`; that is a temporary local workaround. The reproduction above uses direct pinned nixpkgs flake refs for `linuxPackages_zen.kernel`.

Disclosure: this issue report was drafted with assistance from OpenAI Codex using GPT-5.5, then checked against the nixpkgs issue template and the local command output before submission.

## System metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-xanmod1, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`
```

## Notify maintainers

@thiagokokada @jerrysm64 @AxerTheAxe

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

## I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of any known issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

## Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535850
