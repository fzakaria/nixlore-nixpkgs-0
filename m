From: "albertodonato" <albertodonato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmuxPlugins.nord: plugin doesn't load if /bin/sh is not bash
Date: Tue, 29 Jul 2025 07:04:14 +0000
Message-ID: <429284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429284
X-GitHub-Login: albertodonato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The `nord` plugin script fails to run on a system where`/bin/sh` doesn't point to bash.

The script requires bash due to the `_current_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"` expression to find the path where the plugin is located.

When running on a system (such as Ubuntu), where `/bin/sh` doesn't point to bash, this fails silently and doesn't load the plugin.

### Steps to reproduce

Configure tmux on an ubuntu system with

```nix
programs.tmux = {
  enable = true;
  plugins = with pkgs.tmuxPlugins; [
    nord
  ];
};

### Expected behaviour

The plugin script should run correctly

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

This is not running on a nixos system, but Ubuntu with nix enabled.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429284
