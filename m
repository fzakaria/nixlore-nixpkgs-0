From: "chrichrichri" <chrichrichri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/borgmatic: Error when no database defined
Date: Tue, 26 Aug 2025 19:41:07 +0000
Message-ID: <437241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437241
X-GitHub-Login: chrichrichri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When no databases are specified, borgmatic crashes with `CRITICAL Source directories or root pattern paths do not exist: /run/./borgmatic/mariadb_databases, /run/./borgmatic/mysql_databases, /run/./borgmatic/postgresql_databases`.

Thre reason seems to be that the generated config file contains these three lines, although the server which borgmatic is running on does not backup any databases:

```
mariadb_databases: []
mysql_databases: []
postgresql_databases: []
``` 

The error can be avoided by:

a) creating the directories
b) Setting `source_directories_must_exist = lib.mkForce false;`

But both solutions do not seem to be reasonable for me.

### Steps to reproduce

Activate borgmatic service and do not define at least one of the database options.

### Expected behaviour

Run without crash

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.2, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`

### Notify maintainers

@Ekleog 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437241
