From: "MartenBE" <MartenBE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wezterm: no shell integrations
Date: Thu, 09 Oct 2025 15:49:53 +0000
Message-ID: <450347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450347
X-GitHub-Login: MartenBE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Wezterm seems not to have shell integrations installed/enabled by default.

### Steps to reproduce

In NixOs config:

```nix
users.users.martijn = {
    packages = with pkgs; [
        ...
        starship
        ...
        wezterm
        ...
    ];
    shell = pkgs.zsh;
};
```

In WezTerm config (from https://wezterm.org/config/lua/keyassignment/SelectTextAtMouseCursor.html):

```lua
config.mouse_bindings = {
  {
    event = { Down = { streak = 3, button = 'Left' } },
    action = wezterm.action.SelectTextAtMouseCursor 'SemanticZone',
  },
}
```

Triple left clicking selects all text in the whole terminal, not just the output of a command.

If I add the following to my `~/.zshrc`, everything works as expected:

```bash
. "${WEZTERM_EXECUTABLE_DIR}/../etc/profile.d/wezterm.sh"
```

Or:

```bash
wezterm_shell_integration_file="$(nix path-info nixpkgs#wezterm)/etc/profile.d/wezterm.sh" # Support for semantic zones
if [ -e "${wezterm_shell_integration_file}" ]
then
    source "${wezterm_shell_integration_file}"
else
    echo "WARNING: Wezterm shell integration not found!"
fi
```

Shouldn't the support for semantic zones be enabled by default as the `wezterm.sh` file is provided in the package? If not, is this the best way to enable semantic zones? I'd like to avoid home manager for the time being.

### Expected behaviour

Triple left clicking selects only the output of a single command instead of everything.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.11, NixOS, 25.11 (Xantusia), 25.11.20251007.c9b6fb7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/npsan903n6s1f30nrip3fvqkmx8fxwgg-source`
```

### Notify maintainers


@mimame @SuperSandro2000 @thiagokokada 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450347
