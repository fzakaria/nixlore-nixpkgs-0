From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: `build-image` doesn't respect `--specialisation`
Date: Tue, 08 Sep 2026 06:02:55 +0000
Message-ID: <561153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561153
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Follow up issue from https://github.com/NixOS/nixpkgs/issues/555715 (https://github.com/NixOS/nixpkgs/issues/555715#issuecomment-5579964216

`nixos-rebuild build-image` doesn't respect the `--specialisation` flag

### Steps to reproduce

Copied from https://github.com/NixOS/nixpkgs/issues/555715:

`nixos-rebuild build-vm --flake . --specialisation niri -v`
outputs:
```
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos/dotfiles/internal#nixosConfigurations."framework".config.system.build.vm', '-v'], kwargs={'stdout': -1}, env=None, append_local_env=None
```

### Expected behaviour

It should build the specialized configuration:

```
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos/dotfiles/internal#nixosConfigurations."framework".config.specialisation.niri.configuration.system.build.images.VARIANT', '-v'], kwargs={'stdout': -1}, env=None, append_local_env=None
```

So `config.specialisation.NAME.configuration.system.build.image` instead of `config.system.build.images.VARIANT`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Also reported here https://discourse.nixos.org/t/nixos-rebuild-build-vm-specialisations/79282/3

### System metadata

-

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/561153
