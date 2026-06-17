From: "codevogel" <codevogel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vhs: recording failed (ttyd: navigation failed)
Date: Wed, 17 Jun 2026 11:49:53 +0000
Message-ID: <532638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532638
X-GitHub-Login: codevogel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Attempting to run `vhs` has broken since [the commit that upgrades `vhs` from `v0.10.0 > v0.11.0`](https://github.com/NixOS/nixpkgs/commit/b5ca3ee563ddfe718cfbaebb02a519059cc5110c). Fails due to a `ttyd` error which refuses a connection.

Pinning `nixpkgs` to [the commit that upgrades `vhs` from `v0.9.0` to `v0.10.0`](https://github.com/NixOS/nixpkgs/commit/dd77db9265bc70cc04db61ee7f5be82a8c856926) will resolve this issue. 

This issue has not been reported on the `vhs` repo and thus in my eyes likely to be a nix packaging issue.
Unfortunately, I do not currently have any docker container setup to test the `v0.11.0` docker container, but I think it's reasonable to assume that this doesn't happen in their release.

### Steps to reproduce

1. Get the [test.tape](https://github.com/charmbracelet/tree-sitter-vhs/blob/0c6fae9d2cfc5b217bfd1fe84a7678f5917116db/test.tape)
2. Run `nix shell nixpkgs#vhs --command vhs test.tape`



### Expected behaviour

`vhs` starts recording the gif for the `test.tape`.

### Screenshots

_No response_

### Relevant log output

```console
12:55:25 ❯ vhs demo.tape 
File: demo.tape could not open 
ttyd: navigation failed: 
net::ERR_CONNECTION_REFUSED 
recording failed
```

### Additional context

Also present on nix-unstable.

### System metadata

13:43:13 ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

There are no active maintainers in the list. So sorry for the pings, but I had to make some concessions here.

You seem to have made commits after the `v0.10.0` upgrade:

@drupol 
@pbsds 

You seem to be the latest maintainers, even though you are now dropped from the maintainer list:

@penguwin 
@maaslalani 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/532638
