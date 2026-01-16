From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncps: fails, db migration path since v0.5.2 -> v0.6.0 (PR #477912)
Date: Fri, 16 Jan 2026 05:03:57 +0000
Message-ID: <480598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480598
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version
NixOS, 26.05 (Yarara), 26.05.20260113.1412caf
 
### Describe the bug

Since PR #477912 landed ncps pkg upgrade v.0.5.2 -> v0.6.0 but assoc. https://github.com/NixOS/nixpkgs/pull/475423 still pending ncps is broken, b/c sql schema migration files moved. Service fails to start, db schema migration files missing.

```
old: 
--migrations-dir=${cfg.package}/share/ncps/db/migrations 

needed (see pkg): 
--migrations-dir=${cfg.package}/share/ncps/db/migrations/sqlite
```

Pushing commit https://github.com/NixOS/nixpkgs/pull/475423/commits/6c49119e2286b1033cc29de1f792f8925b9a8133 from PR #4777912 bundle would be a quick fix. 

### Steps to reproduce

services.ncps.enable = true;

### Expected behaviour

ncps systemd startup

### Screenshots

_No response_

### Relevant log output

```console
Jan 16 04:35:31 srv ncps-pre-start[4183]: Error: no migration files found
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260113.1412caf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480598
