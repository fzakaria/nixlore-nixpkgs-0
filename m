From: "coldwitness" <coldwitness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos/fish:_generateCompletions_fails_with_fish_4.8.0_=E2=80=94?= =?utf-8?q?_create=5Fmanpage=5Fcompletions.py_removed_upstream?=
Date: Thu, 25 Jun 2026 02:00:21 +0000
Message-ID: <535122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535122
X-GitHub-Login: coldwitness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since fish 4.8.0 (upstream release (https://github.com/fish-shell/fish-shell/releases/tag/4.8.0)), the share/fish/tools/ directory was removed from the fish package output. This includes create_manpage_completions.py and deroff.py. However the NixOS programs.fish module's generateCompletions feature (enabled by default) still references ${cfg.package}/share/fish/tools/create_manpage_completions.py at line 268, causing a build failure when programs.fish.enable = true.
The error is:
python: can't open file '.../fish-4.8.0/share/fish/tools/create_manpage_completions.py': [Errno 2] No such file or directory
This breaks the entire system build for any configuration with fish enabled, as every package in environment.systemPackages with man pages triggers this file-completion derivation.

### Steps to reproduce

1. Pin nixpkgs to a commit that includes fish 4.8.0 (e.g. fe63b1af18d5cc01547541669ec4f918014b7b2c).
2. Add programs.fish.enable = true; to configuration.nix.
3. Run nixos-rebuild build (or nh os switch).
4. Observe build failure in *‑fish‑completions derivations.

### Expected behaviour

Either:
- The module should handle the absence of create_manpage_completions.py gracefully (e.g. skip completion generation when the script is missing), or
- The module should be updated to use the new fish 4.8.0 approach for generating completions, or
- generateCompletions should remain functional without relying on a removed script.

### Screenshots

https://github.com/user-attachments/assets/fd789dd9-7b3b-4098-a54d-f8eee8199148

### Relevant log output
```console
error: Cannot build '...-bash-interactive-5.3p9-fish-completions.drv'.
  Reason: builder failed with exit code 1.
  Last 1 log lines:
  > python: can't open file '...-fish-4.8.0/share/fish/tools/create_manpage_completions.py': [Errno 2] No such file or directory
```
### Additional context

The relevant code is at nixos/modules/programs/fish.nix:
srcs = [
  "${cfg.package}/share/fish/tools/create_manpage_completions.py"
  "${cfg.package}/share/fish/tools/deroff.py"
];
This was introduced in the original completion generation PR (#52464) and later refined in #56446. Fish 4.8.0 removed the tools/ directory entirely — neither create_manpage_completions.py nor deroff.py exist in the upstream 4.8.0 release.
A workaround for users is to set programs.fish.generateCompletions = false;.

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260624.b28538e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wbl3lx8r1rcsy42cvg9mm1j197d96lcx-source`

### Notify maintainers

Module maintainers: @llakala @sigmasquadron
Fish package maintainers: @adamcstephens @cole-h @winter @rvdp

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535122
