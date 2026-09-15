From: "Adurol" <Adurol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rssguard: startup failure with commit b43bb9b
Date: Tue, 15 Sep 2026 16:04:32 +0000
Message-ID: <563621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563621
X-GitHub-Login: Adurol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

With commit https://github.com/NixOS/nixpkgs/commit/b43bb9b83dff3cc96fea199f249a27a6c601df85 rssguard fails to start properly.

RSSGuard starts with an empty feed list, even if an known configuration / feed archive exists. After initialization the default window for account creation pops up, but it is empty. Trying to add a new account will crash RSSGuard.


### Steps to reproduce

Enable 
```
users.users.${username}.packages = with pkgs; [
  rssguard
];
```
in the NixOS configuration and build a generation with hydra build 34ab99075ac4 or later.

Workaround:
```
users.users.${username}.packages = with pkgs; [
  (rssguard.overrideAttrs (old: {
      cmakeFlags = (old.cmakeFlags or []) ++ [
      (lib.cmakeFeature "CMAKE_BUILD_TYPE" "\"Release\"")
      ];
  }))
];
```

### Expected behaviour

Startup of RSSGuard and loading of the known feeds.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This issue is connected to issue https://github.com/NixOS/nixpkgs/issues/427019

### System metadata

```
- system: `"x86_64-linux"`
- host os: `Linux 7.2.5, NixOS, 26.11 (Zokor), 26.11.20260913.ef34387`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- nixpkgs: `/nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source`
```
Please note that this system metadata is with the enabled workaround!

### Notify maintainers

@tomodachi94 
@jluttine 
@tebriel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563621
