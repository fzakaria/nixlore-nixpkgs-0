From: "boredsquirrel" <boredsquirrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/AutoUpgrade: run arbitrary commands
Date: Sun, 03 May 2026 20:45:17 +0000
Message-ID: <516224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516224
X-GitHub-Login: boredsquirrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the proposed module

The `autoUpgrade` module is very useful and well integrated, in comparison to a self-made systemd service.

It could be used to run arbitrary commands after or before the upgrade.

So, adding custom `ExecPre` and `ExecPost` commands, and also editing the main `ExecStart` command.

This would avoid needing to solve any custom use case, as users could just use shell script to implement them.

### Additional context

For example, using a tool to check the current system and depending on the output, building it.

it could also include an if clause, like
- "if toolxyz says my system has a vulnerable kernel, reboot"
- "if nix-log-check says hydra has all packages I require cached, build the system, else give an error messag to the user"

This would be tremendously useful for all kinds of operations, like [following use case](https://discourse.nixos.org/t/any-way-to-prevent-local-compilation/10272)

### Alternatives

Alternatively, users might be able to add additions to `/etc/systemd/system/nixos-upgrade.service.d/override.conf`, which would of course be a hassle, but might preserve the rest of the service and work that way.

### Notify maintainers

@K900 @r-vdp @herbetom @Stunkymonkey @raboof (sorry for tagging, maybe you can help)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516224
