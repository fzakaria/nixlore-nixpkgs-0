From: "port22exposed" <port22exposed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: config/shells-environment
Date: Sun, 03 May 2026 01:25:56 +0000
Message-ID: <516012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516012
X-GitHub-Login: port22exposed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

I was working on my NixOS configuration recently and found a very confusing to trace option set. I use the `fish` shell globally on my system via `programs.fish.enable` but noticed that the following aliases were set by default:

`l = "ls -alh"`
`ll = "ls -l"`
`ls = "ls --color=tty"`

I searched through my configuration and couldn't find why these were set as a default, nor could I find any documentation entries relating to it. Even on NixOS option search, it says that `programs.fish.shellAliases` should be a blank attribute set by default. So, I decided to use `nixos-option` to figure out what defined it.

To my surprise, it came from `nixos/modules/programs/fish.nix`: `programs.fish.shellAliases` maps to `environment.shellAliases`.

Then, I ran `nixos-option` on `environment.shellAliases` and it says the definition came from `nixos/modules/config/shells-environment.nix`. The default is once again not blank, but rather the attribute set that `programs.fish.shellAliases` received set with mapAttrs:
https://github.com/NixOS/nixpkgs/blob/15f4ee454b1dce334612fa6843b3e05cf546efab/nixos/modules/config/shells-environment.nix#L235-L239

I couldn't find any documentation for this either.

### Proposed solution

```markdown

```

### Notify maintainers

I could not find any applicable as I am talking about modules.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516012
