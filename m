From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixpkgs: Unclear semantics for `config.allowUnfreePredicate`
Date: Sat, 25 Jul 2026 15:45:16 +0000
Message-ID: <545644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545644
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Currently, the `nixpkgs.config` option is a rather freeform one https://github.com/NixOS/nixpkgs/blob/e2587caef70cea85dd97d7daab492899902dbf5d/nixos/modules/misc/nixpkgs.nix#L38. Some special handling is done to correctly merge subattributes such as `allowUnfreePackages`. However, behaviour concerning `allowUnfreePredicate` is unclear. It seems that it takes the last seen value, and doesn't fail if it is declared multiple times.

Nonetheless, I think failing isn't the correct semantics for this option. In my opinion, it should be `||`ing different declarations.

I'm going to open/draft a PR in this direction.

This kind of is a duplicate of #468647 which hasn't seen a lot of activity lately.

### Steps to reproduce

In module `a.nix`, have
```nix
{...}: {
  nixpkgs.config.allowUnfreePredicate = test0;
}
```

And in module `b.nix`, have
```nix
{...}: {
  nixpkgs.config.allowUnfreePredicate = test1;
}
```

Importing both `a.nix` and `b.nix` makes the resulting `nixpkgs.config.allowUnfreePredicate` be either `test0` or `test1` depending on which was seen first or last (I don't precisely know the order, but only one is taken into account).


### Expected behaviour

Importing `a.nix` and `b.nix` should result in
```nix
config.nixpkgs.config.allowUnfreePredicate = p: test0 p || test1 p;
```

This should also take into account the default behaviour which is to take allow all packages declared in `allowUnfreePackages`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.39, NixOS, 26.11 (Zokor), 26.11.20260723.e2587ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20260724-dev_e1f93ed
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ax/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ax/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/ax/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ax/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ax/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1p9khzh3l4mysy2di8qhvjdjly44xklf-lix-2.96.0-dev-pre20260724-dev_e1f93ed/share`
 - nixpkgs: `/nix/store/llgwlxshmy0ifvxh7f8wq53vk5x7vd13-source`



### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/545644
