From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab: broken and painful upgrades, gitlab has to be made available as multiple versioned packages?
Date: Wed, 09 Dec 2026 05:29:56 +0000
Message-ID: <599697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599697
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

I currently have `gitlab` version `18.11.6` installed.
All `unstable`, `26.11` and deprecated `26.05` have the `gitlab` package at version `19.5.9`.
Therefore NixOS wants to upgrade `gitlab` to version `19.5.9`.

However this is not a legal upgrade.

According to https://docs.gitlab.com/update/upgrade_paths/ 

> required upgrade stops occur at versions:
> 
>     19.2
>     19.5
>     19.8
>     19.11
> 
> You MUST upgrade to those versions of GitLab 19 before upgrading to later versions. 

Therefore `nixos-rebuild` might break gitlab.

There is a `gitlab-db-config.service` that executes the following Gitlabe Rake tasks: gitlab-rake gitlab:db:configure.
However, the gitlab-rake wrapper is constructed from the single GitLab package selected in `services.gitlab.packages.gitlab`. Its Ruby environment, working directory and Rakefile all point to that package. So when it tries to upgrade to GitLab `19.5.9`, NixOS wrongly only invokes the `19.5.9` migration code, not a sequence of migration environments for GitLab `19.2` and `19.5`.

To add insult to injury you also have to carefully manually upgrade PostgreSQL because "PostgreSQL >= 17 is required to run GitLab 19" which blocks `nixos-rebuilds` and needs very careful management to get right. See also related issue https://github.com/NixOS/nixpkgs/issues/416009



### Steps to reproduce

Do a `nix flake update && nixos-rebuild switch`. An illegal update occurs, if it works at all.

### Minimal reproducer

```nix

```

### Expected behaviour

Either:

1. make the upgrade service smart so it stops at all required intermediate versions and runs it's migration, before proceeding. Carefully also juggling the required PostgreSQL version, if necessary.
2. Or instead of just providing a single package `gitlab`, also provide `gitlab_19_2`, `gitlab_19_5`, `gitlab_19_8` (when released) and `gitlab_19_11` (when released) so I can use them for `services.gitlab.packages.gitlab`.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Upgrading this is soooo painful right now, also with the collation version warnings: `The database was created using collation version 2.40`.

And PosgreSQL updates require an update script that builds both the old and the new PosgreSQL versions, and that has to be independent from the nixos system flake, or it might deadlock you.

### System metadata

nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (18.7 KiB download, 59.9 KiB unpacked):
  /nix/store/xknwpg5yjxxsffmwdmpys269543wpdy5-stdenv-linux
copying path '/nix/store/xknwpg5yjxxsffmwdmpys269543wpdy5-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260716.4382ed2` [note: same occurs with 26.11]
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/l04zqfll8qf058bcdbmfq1vnlrc24p4l-source`

### Notify maintainers


@gabyx @krav @leona-ya @talyz @yayayayaka 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599697
