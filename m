From: "chrisrnj" <chrisrnj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scx_rustscheds
Date: Mon, 09 Nov 2026 05:05:28 +0000
Message-ID: <585262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585262
X-GitHub-Login: chrisrnj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

On an aarch64 machine, enable scx-loader
```nix
  services.scx-loader = {
    enable = true;
    config.default_sched = "scx_bpfland";
  };
```


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352699711

### Relevant log output

```console
more than 65536 characters, check https://gist.github.com/chrisrnj/92a372d77a4c1e351c73c11e964a8f68
```

### Additional context

It compiles fine when nixpkgs is locked to rev f9a75f41be3a74eab55d3a7679d34ad6cc0da977 (which is after the removal of the scx module), so this issue started happening after an update that was not related to the scx_rustscheds package itself. Possibly #537108 (when it arrived on nixos-unstable)?

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.2.15, NixOS, 26.11 (Zokor), 26.11.20261105.f9a75f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/69cv4qac0rr54nkyq5wmz1yramz7xz1z-source`

### Notify maintainers

@johnrtitor @Gliczy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585262
