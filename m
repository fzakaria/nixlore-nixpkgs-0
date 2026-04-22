From: "chopper2000uk" <chopper2000uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/starship: support existing STARSHIP_CONFIG environment value
Date: Wed, 22 Apr 2026 11:38:54 +0000
Message-ID: <512357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512357
X-GitHub-Login: chopper2000uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Currently the module checks for the existence of the default configuration at `$HOME/.config/starship.toml` and if it doesn't exist sets the environment variable `STARSHIP_CONFIG` to use the resulting modules settings. Perhaps it should also check if `STARSHIP_CONFIG` has already been set to a path that exists? Something like:
```bash
if [[ ! -f "${STARSHIP_CONFIG:-$HOME/.config/starship.toml}" ]]; then
  ...
```

### Steps to reproduce

```nix
environment.interactiveShellInit = ''
  export STARSHIP_CONFIG="$XDG_CONFIG_HOME/starship/starship.toml"
'';
programs.starship.enable = true;
```

### Expected behaviour

For `starship init` to use the configuration in `$XDG_CONFIG_HOME/starship/starship.toml`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 26.05 (Yarara), 26.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/rdc3yhha0ncjymjx5vf2r34dlxs8cacs-source`

### Notify maintainers

@danth @Frostman @0xda157 @SigmaSquadron

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512357
