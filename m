From: "gmarti" <gmarti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: frigate: When using frigate+, model is downloaded at every startup
Date: Wed, 23 Jul 2025 10:44:04 +0000
Message-ID: <427714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427714
X-GitHub-Login: gmarti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

In nixos, frigate cache is /var/cache/frigate
and model_cache is /var/cache/frigate/model_cache

At prestart the service does `rm --recursive --force /var/cache/frigate/*`

The model_cache get removed and frigate+ has to download a new model at each startup

### Steps to reproduce

Enable frigate+

startup the service a first time (long startup to download the model)

restart the service

again long startup (download the model again)

### Expected behaviour

I'm not sure we want the model_cache to be cleanup at each startup?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250718.f01fe91`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/4878dzkl1bdxv6wqavzy7bdracvl9q16-source`


### Notify maintainers

@mweinelt  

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427714
