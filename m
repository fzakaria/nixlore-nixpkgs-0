From: "ibbem" <ibbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.haystack-ai: marked as broken for an outdated reason
Date: Tue, 27 Jan 2026 23:13:38 +0000
Message-ID: <484569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484569
X-GitHub-Login: ibbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The package `python3Packages.haystack-ai` is marked as broken. A [code comment](https://github.com/NixOS/nixpkgs/blob/3729c9f9bb6f2a84df28d45b9e5ffcf93f62385c/pkgs/development/python-modules/haystack-ai/default.nix#L269) claims that [haystack-ai is incompatible with pydantic version 2 which is resolved upstream by now](https://github.com/deepset-ai/haystack/issues/5304).

### Steps to reproduce

Run `nix-build -A python3Packages.haystack-ai` and check [the reason in the code](https://github.com/NixOS/nixpkgs/blob/3729c9f9bb6f2a84df28d45b9e5ffcf93f62385c/pkgs/development/python-modules/haystack-ai/default.nix#L269).

### Expected behaviour

`nix-build -A python3Packages.haystack-ai` should succeed or the code comment explaining why it's broken should reflect an up to date reasoning.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I discovered this while trying to fix https://github.com/NixOS/nixpkgs/pull/484555. In particular, I'm not a user of haystack-ai and just want to inform you that the upstream version incompatibility has been resolved.
Note that building with `NIXPKGS_ALLOW_BROKEN=1` reveals that there are some new dependencies. All new dependencies except `haystack-experimental` are already packaged in nixpkgs as far as I can tell.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.20260122.078d69f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/ws6jqxhhvy2nzjqmp7h8a1546ygrsfk6-source`

### Notify maintainers

@happysalada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484569
