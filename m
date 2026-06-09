From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-bug: fish shell completions do not work
Date: Tue, 09 Jun 2026 09:24:51 +0000
Message-ID: <529848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529848
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`git-bug` installs its fish completion file without the required `.fish` suffix. The package currently outputs `share/fish/vendor_completions.d/git-bug` and Fish only [autoloads completion files](https://fishshell.com/docs/current/completions.html#where-to-put-completions) in `vendor_completions.d` when their filename ends in `.fish`.

### Steps to reproduce

Build `git-bug` from nixpkgs and ask fish to complete `git-bug` using the package's installed completion path:

    out="$(nix build --no-link --print-out-paths nixpkgs#git-bug)"
    fish -C "set -g fish_complete_path $out/share/fish/vendor_completions.d; set -gx PATH $out/bin \$PATH" -c 'complete -C "git-bug "'

### Expected behaviour

Fish should load the installed completion and show `git-bug` subcommands such as `bug`, `bridge`, `pull`, and `push`.

The fish completion should be installed as:

    share/fish/vendor_completions.d/git-bug.fish

### Screenshots

_No response_

### Relevant log output

    out="$(nix build --no-link --print-out-paths nixpkgs#git-bug)"
    find "$out/share/fish/vendor_completions.d" -maxdepth 1 -type f
    # /nix/store/...-git-bug-0.10.1/share/fish/vendor_completions.d/git-bug

    fish -C "set -g fish_complete_path $out/share/fish/vendor_completions.d; set -gx PATH $out/bin \$PATH" -c 'complete -C "git-bug "'
    # falls back to file completions instead of git-bug subcommands

    tmp="$(mktemp -d)"
    cp "$out/share/fish/vendor_completions.d/git-bug" "$tmp/git-bug.fish"
    fish -C "set -g fish_complete_path $tmp; set -gx PATH $out/bin \$PATH" -c 'complete -C "git-bug "'
    # bridge	List bridges to other bug trackers
    # bug	List bugs
    # ...

### Additional context

The package currently installs completions with [`installShellCompletion`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gi/git-bug/package.nix):

    installShellCompletion \
      --bash misc/completion/bash/git-bug \
      --zsh misc/completion/zsh/git-bug \
      --fish misc/completion/fish/git-bug

Because the upstream fish completion file is named `misc/completion/fish/git-bug`, `installShellCompletion --fish` preserves that basename and installs it without `.fish`.

Minimal fix (will link this issue in my pr):

    installShellCompletion \
      --cmd git-bug \
      --bash misc/completion/bash/git-bug \
      --zsh misc/completion/zsh/git-bug \
      --fish misc/completion/fish/git-bug

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - nixpkgs: `/nix/store/f78lkqnk63pd0kf52zf2wcx35p1nnalr-source`

### Notify maintainers

@royneary @DeeUnderscore 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/529848
