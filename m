From: "gastrodon" <gastrodon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: gitconfig not being placed
Date: Fri, 12 Dec 2025 03:38:31 +0000
Message-ID: <470046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470046
X-GitHub-Login: gastrodon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

I'm trying to configure nix via nix-darwin on mac. I have a `programs.git.config` value that nix seems to accept, but the gitconfig file is not being placed anywhere ( `git config list --show-origins` confirms this ). It looks like it wants to place it in `/etc/gitconfig` by default, but I can't seem to change this behavior?

### Steps to reproduce

1. configure a working nix-darwin flake that uses home-manager
2. set git config
```nix

  programs.git = {
    enable = true;
    settings = {
      commit.verbose = true;
      core.editor = "vim";

      core.excludesfile = "~/.gitignore";
    };
  };
```
3. switch to this nix flake
```sh
NIXPKGS_ALLOW_UNFREE=1 nix run nix-darwin \
    --extra-experimental-features 'nix-command flakes' \
    -- switch --impure --show-trace --flake ."$@";
```
4. Nix switch exits `0`, but git config is not placed


### Expected behaviour

`git config list` should reflect my config entries

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/2f33dl1xv3wcw07qw3izsj3aw4ws9qch-source`
```

### Are you using nix-darwin?

Yes

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470046
