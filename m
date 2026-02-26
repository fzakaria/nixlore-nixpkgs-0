From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: makemkv
Date: Thu, 26 Feb 2026 12:35:06 +0000
Message-ID: <494356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494356
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Attempt to add `makemkv` to your packages list

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
┏━ 4 Errors:
┃ error: Cannot build '/nix/store/75f811kz9vlb33ki2rcrj4kffv1jaar6-nixos-system-yzma-25.11.6495.e764fc9a4058.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/k804g5hgxzn6a0rn850nngzb2vk2hds7-nixos-system-yzma-25.11.6495.e764fc9a4058
┃ error: Cannot build '/nix/store/9wncrm3n2rmpmf342plxb661074gx2zz-system-path.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/618m3kyf0lrhkixy264crp90g54na4ch-system-path
┃ error: Cannot build '/nix/store/nkf65g1c74svhrz0ylk9s1ydabm0kklv-makemkv-1.18.3.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/pbrw1mshxwnzzgqg5wmawn33671qa726-makemkv-1.18.3
┃ error: hash mismatch in fixed-output derivation '/nix/store/r8m5gqcrjk5lf2p07ws7zl4hag7a82gm-makemkv-bin-1.18.3.tar.gz.drv':
┃          specified: sha256-we5yCukbJ2p8ib6GEUbFuTRjGDHo1sj0U0BkNXJOkr0=
┃             got:    sha256-s8qloVEQU7+8HKLPo52FoPvhvuDZfqMzXndVoNzOkEM=
```

### Additional context

I am currently trying to update my system, but the process is failing due to an error with MakeMKV's servers, which appear to be serving a corrupted `.tar.gz` file.

This issue appears to be reported [on their forum](https://forum.makemkv.com/forum/viewtopic.php?f=3&t=41153), although their forum is down at the time of writing.

All updates of my system have been failing for multiple days due to this issue. I am opening this issue on the chance that there is something that can be done about this on the `nixpkgs` end, rather than hoping that they fix their servers in a timely manner.

When I search Hydra for `makemkv`, I get a 500 error:

```
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%makemkv%', 2='10'] at /nix/store/hdj68bmhalazzvq81f3v9mw2dcly29sf-hydra-0.1.20260130.a9581bc/libexec/hydra/lib/Hydra/Controller/Root.pm line 545
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 25.11 (Xantusia), 25.11.6327.c217913993d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/hknnhckf6b70w5h6mb7nxqjshszl5gg6-nixos-25.11/nixos`


### Notify maintainers

@jchv

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494356
