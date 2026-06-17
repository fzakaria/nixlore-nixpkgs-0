From: "DavidOliver" <DavidOliver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eddie: eddie-cli fails to elevate: "Unexpected path mismatch"
Date: Wed, 17 Jun 2026 00:22:04 +0000
Message-ID: <532507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532507
X-GitHub-Login: DavidOliver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

eddie-cli cannot acquire the privileges it needs to establish a tunnel. Elevation is requested (sudo prompt appears), but Eddie then aborts.

eddie-ui (the GUI) is not affected by this bug.

### Steps to reproduce

1. Run `eddie-cli` and observe the "Unexpected path mismatch" failure when attempting to elevate.

### Expected behaviour

Eddie CLI gets elevated permissions.

### Screenshots

_No response_

### Relevant log output

```console
F 2026.06.16 16:04:27 - Unable to obtain elevated privileges (required): Unable to start (Exception: Unexpected path mismatch, elevated: /nix/store/i6cm4kirdky0z6p4wrydr2yi0m8akg0v-eddie-2.24.6/lib/eddie-ui, client:
  /nix/store/i6cm4kirdky0z6p4wrydr2yi0m8akg0v-eddie-2.24.6/lib/eddie). Look https://eddie.website/support/elevation/ to address this issue.
  . 2026.06.16 16:04:27 - Shutdown in progress
  . 2026.06.16 16:04:27 - Shutdown complete
```

### Additional context

Claude Code (Opus 4.8) found this out:

> ### Root cause
> 
> Eddie's elevated helper enforces a security check: the directory of the running helper (realpath of /proc/self/exe) must string-equal the directory the client reports. See src/Lib.CLI.Elevated/src/ibase.cpp (the session-key handler):
> 
> ```
>   if (GetProcessPathCurrentDir() != params["path"])
>       ThrowException("Unexpected path mismatch, elevated: "
>           + GetProcessPathCurrentDir() + ", client: " + params["path"]);
> ```
> 
> The current postInstall in `pkgs/by-name/ed/eddie/package.nix` installs `eddie-cli` into `$out/lib/eddie`, but installs `eddie-cli-elevated` into `$out/lib/eddie-ui` and only symlinks it into `lib/eddie`:
> 
> `ln -s $out/lib/eddie-ui/eddie-cli-elevated $out/lib/eddie/eddie-cli-elevated`
> 
> When `eddie-cli` (in `lib/eddie`) launches the helper, the helper's `/proc/self/exe` resolves the symlink back to `lib/eddie-ui`, so the directories differ and elevation is refused. The GUI works only because its client binary also resolves to `lib/eddie-ui`, coincidentally matching the helper.
> 
> ### Suggested fix
> 
> Install the helper as a real file in lib/eddie instead of a cross-directory symlink, e.g. change that line to:
> 
> `cp $out/lib/eddie-ui/eddie-cli-elevated $out/lib/eddie/eddie-cli-elevated`
> 
> (The accompanying `Lib.Platform.Linux.Native.so` symlink does not need changing — `dlopen` follows symlinks, and the check only inspects the elevated binary's own path.)
> 
> Verified locally via an overlay that replaces the symlink with a copy: `eddie-cli` then elevates and connects normally.

It wrote me a local fix:

```nix
  # Eddie's elevated helper refuses to run unless it lives in the *same*
  # directory as the eddie-cli client: it compares realpath(/proc/self/exe)'s
  # dir against the dir the client reports (Lib.CLI.Elevated/src/ibase.cpp,
  # "Unexpected path mismatch"). nixpkgs installs eddie-cli in lib/eddie but
  # only symlinks the helper there from lib/eddie-ui, so the realpath resolves
  # to lib/eddie-ui and elevation aborts. Replace the cross-dir symlinks with
  # real copies so both resolve to lib/eddie.
  nixpkgs.overlays = [
    (final: prev: {
      eddie = prev.eddie.overrideAttrs (old: {
        postInstall = (old.postInstall or "") + ''
          rm -f $out/lib/eddie/eddie-cli-elevated \
                $out/lib/eddie/Lib.Platform.Linux.Native.so
          cp $out/lib/eddie-ui/eddie-cli-elevated \
             $out/lib/eddie/eddie-cli-elevated
          cp $out/lib/eddie-ui/libLib.Platform.Linux.Native.so \
             $out/lib/eddie/Lib.Platform.Linux.Native.so
          chmod +x $out/lib/eddie/eddie-cli-elevated
        '';
      });
    })
  ];
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11, nixos-unstable"` (I'm now using a flake for system config, using 26.05)
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

### Notify maintainers

@ryand56 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532507
