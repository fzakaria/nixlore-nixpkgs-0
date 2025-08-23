From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option: fails when flake.nix is not at the root of a local git repo
Date: Sat, 23 Aug 2025 15:06:12 +0000
Message-ID: <436214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436214
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When /etc/nixos/flake.nix is a symlink to a local git repository, and the symlink target is _not_ at the root of that repository, nixos-option currently fails.

nixos-rebuild handles this just fine, for what it's worth.

One way of fixing this would be to use the `git+file:///REPOPATH/?dir=SUBDIR` flake URL syntax, but imho it would probably be best for nixos-option and nixos-rebuild to use the same logic for this.

### Steps to reproduce

1. set up a local git repository with flake.nix _not_ at the root of the repo
2. symlink /etc/nixos/flake.nix to that path
3. run nixos-option

### Expected behaviour

nixos-option should still work

### Screenshots

```console
┌─( benley@nyanbox )─( ~/p/dotfiles )─( master *+ )
└(1)─> $ ls -l /etc/nixos/flake.nix
lrwxrwxrwx 1 root root 50 Jun  2  2024 /etc/nixos/flake.nix -> /home/benley/p/dotfiles/machines/nyanbox/flake.nix

┌─( benley@nyanbox )─( ~/p/dotfiles )─( master *+ )
└─> $ ls -l /home/benley/p/dotfiles/machines/nyanbox/flake.nix
-rw-r--r-- 1 benley users 584 Jul 22 21:10 /home/benley/p/dotfiles/machines/nyanbox/flake.nix

┌─( benley@nyanbox )─( ~/p/dotfiles )─( master *+ )
└─> $ nixos-option
error:
       … while evaluating a branch condition
         at /nix/store/gj6hz9mj23v01yvq1nn5f655jrcky1qq-nixos-option.nix:160:1:
          159| in
          160| if !lib.hasAttrByPath path' nixos.config then
             | ^
          161|   throw "Couldn't resolve config path '${lib.showOption path'}'"

       … in the argument of the not operator
         at /nix/store/gj6hz9mj23v01yvq1nn5f655jrcky1qq-nixos-option.nix:160:5:
          159| in
          160| if !lib.hasAttrByPath path' nixos.config then
             |     ^
          161|   throw "Couldn't resolve config path '${lib.showOption path'}'"

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Path 'flake.nix' does not exist in Git repository "/home/benley/p/dotfiles".
```

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.11 (Xantusia), 25.11.20250531.910796c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(benley): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/dax78flrvcdir20swzlcm64va09nh5x8-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/436214
