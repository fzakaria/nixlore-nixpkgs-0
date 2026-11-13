From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: golink: fails to build under Golang 1.27
Date: Fri, 13 Nov 2026 02:52:10 +0000
Message-ID: <587482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587482
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Unstable (26.11)

### Describe the bug

```
       > Building subPackage .
       > # github.com/go-json-experiment/json
       > vendor/github.com/go-json-experiment/json/alias.go:618:21: undefined: json.SkipFunc
       > vendor/github.com/go-json-experiment/json/alias.go:957:14: undefined: json.DiscardUnknownMembers
```

I believe the issue is that these were removed in 1.27.

Upstream had to bump dependencies when they changed their Golang version: https://github.com/tailscale/golink/commit/2a5a7c18f5b3ce3e56220d446876e6a386979f40

It may be necessary to roll up the golink version to that revision.

### Steps to reproduce

Builds are failing in hydra for all three architectures, for example:

https://hydra.nixos.org/log/51yxcmqs3b5srya09rh9x81gql0nipwq-golink-1.0.0-unstable-2026-07-03.drv
https://hydra.nixos.org/log/c90xcz90dacxpsfc76q6jd7w5vvl77sf-golink-1.0.0-unstable-2026-07-03.drv
https://hydra.nixos.org/log/083yl02kll40cck8z3lisd3ysk8cxg3g-golink-1.0.0-unstable-2026-07-03.drv

### Expected behaviour

Things in NixOS should build.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11.20261105.f9a75f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/4rwf9a42lpij7vhpwxjz8nzb3cpkf4zx-source`

### Notify maintainers

@fabaff 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587482
