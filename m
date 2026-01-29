From: "beckend" <beckend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix: subcommand eval - option impure-derivations is ignored
Date: Thu, 29 Jan 2026 15:14:41 +0000
Message-ID: <485071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485071
X-GitHub-Login: beckend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

```fish
admin💻linken-laptop 🗂️ /etc/nixos on main ✓
> nix eval --impure --extra-experimental-features impure-derivations '.#nixosConfigurations."host_admin:x86_64-linux".config.this.monkeys.pre-evaluation.impure-local-execution'
«error: experimental Nix feature 'impure-derivations' is disabled; add '--extra-experimental-features impure-derivations' to enable it»
                                                                                                                        [ 0s515 | Jan 29 03:56PM ]
admin💻linken-laptop 🗂️ /etc/nixos on main ✓
> cat ~/.config/nix/nix.conf
experimental-features = cgroups flakes nix-command impure-derivations
```

### Steps to reproduce

1. Create an impure derivation somewhere in your nixos config

```nix
my-derivation = pkgs.runCommandLocal
      "impure-pre-eval-runner"
      {
        __noChroot = true;
        __impure = true;
        preferLocalBuild = true;
        allowSubstitutes = false;
      }
      ''
         ${pkgs.uutils-coreutils-noprefix}/cat /etc/nix/nix.conf
      '';
```

2. Backup your nix.conf, and only use this minimal override `~/.config/nix/nix.conf`

```nix
experimental-features = nix-command flakes impure-derivations
```

3. Execute nix eval, I assigned my derivation to an option, so I can evaluate it.

```shell
nix eval --impure --extra-experimental-features impure-derivations '.#nixosConfigurations."my-host".config.some-path.my-derivation'
```

### Expected behaviour

It should evaluate just fine.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

[debug.txt](https://github.com/user-attachments/files/24941274/debug.txt)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7-cachyos-lto, NixOS, 25.11 (Xantusia), 25.11.20260129.27e6b7b`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/a37mhq8s8yb1vnh7hy5yx6vfl9ggxdfl-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/485071
