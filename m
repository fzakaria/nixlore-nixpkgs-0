From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: remote deployment with --profile-name: Permission denied
Date: Sat, 29 Aug 2026 13:03:02 +0000
Message-ID: <557687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557687
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When combinding `--target-host` and `--profile-name` and `--elevate=sudo` updating the profile on the remote machine fails with:
`[Errno 13] Permission denied: '/nix/var/nix/profiles/system-profiles'`

### Steps to reproduce

Have some remote machine where nixos-rebuild-ng can deploy to and some NixOS, I used a Flake to check, then run the following command or similar:

```
nixos-rebuild -S  --target-host foo@baz boot --profile-name "bar" --flake ".#xyz"
```

### Expected behaviour

The profile is deployed and available at boot.

### Screenshots

_No response_

### Relevant log output

```console
$ nixos-rebuild -S --keep-going  --target-host marco@vm-nixos boot --profile-name "unstable" --flake ".#vm-nixos-unstable"
nixos-rebuild: warning: --ask-elevate-password without --elevate, falling back to --elevate=sudo
[Errno 13] Permission denied: '/nix/var/nix/profiles/system-profiles'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.05 (Yarara), 26.05.20260812.9f78f44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/g7zjvyb4yam5yrjkgf3p6z63rmyqjcmj-source`


### Notify maintainers

@thiagokokada 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/557687
