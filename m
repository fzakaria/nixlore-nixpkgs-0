From: "depeo" <depeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvmet-cli: not working properly due to missing dependency
Date: Fri, 09 Jan 2026 17:23:33 +0000
Message-ID: <478475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478475
X-GitHub-Login: depeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hello, nvmet-cli require python313-six to work properly.
```
Traceback (most recent call last): File "/nix/store/n6y6px21lrca6wk262lr5zbr94gbm4ha-nvmet-cli-0.7/bin/.nvmetcli-wrapped", line 27, in <module> import nvmet as nvme File "/nix/store/n6y6px21lrca6wk262lr5zbr94gbm4ha-nvmet-cli-0.7/lib/python3.13/site-packages/nvmet/__init__.py", line 1, in <module> from .nvme import Root, Subsystem, Namespace, Port, Host, Referral, ANAGroup File "/nix/store/n6y6px21lrca6wk262lr5zbr94gbm4ha-nvmet-cli-0.7/lib/python3.13/site-packages/nvmet/nvme.py", line 26, in <module> from six import iteritems ModuleNotFoundError: No module named 'six'
```
I currently use this overlay to solve the issue:
```
final: prev: {
  python313Packages = prev.python313Packages.overrideScope (self: super: {
    nvmet-cli = super.nvmet-cli.overrideAttrs (old: {
      propagatedBuildInputs =
        (old.propagatedBuildInputs or []) ++ [self.six];
    });
  });
}
```
It would be great if six could be added to propagatedBuildInputs.

### Steps to reproduce

Install it and try to use it.

### Expected behaviour

I expect it to work without having to add an overlay,

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

nixos 26.05 unstable

### Notify maintainers

@Hoverbear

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478475
