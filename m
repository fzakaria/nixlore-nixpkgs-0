From: "TymanWasTaken" <TymanWasTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mediawiki: remote postgresql database logic incorrect
Date: Sun, 05 Oct 2025 08:20:42 +0000
Message-ID: <448766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448766
X-GitHub-Login: TymanWasTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using a remote postgresql database for mediawiki, the current module will construct `dbAddr` as a `host:port` combination, and pass that to the mediawiki configuration and use it in the init script. However, while MySQL uses this format, afaict postgres should instead have only the host, and use the [$wgDBport](https://www.mediawiki.org/wiki/Manual:$wgDBport) option to specify the port instead. Because of this, mediawiki tries to resolve `host:port` as a DNS address and is unable to connect to the database.

### Steps to reproduce

1. Create a NixOS configuration containing mediawiki
2. Configure PostgresSQL with `services.mediawiki.database.createLocally = false;`
3. Mediawiki init script fails to connect to the database

### Expected behaviour

Mediawiki should successfully connect to the remote postgres DB

### Screenshots

_No response_

### Relevant log output

```console
Oct 05 02:04:45 mediawiki mediawiki-init-start[382]: Cannot connect to database mediawiki: Cannot access the database: Unable to connect to PostgreSQL server: could not translate host name "172.16.0.2:5432" to address: Name or service not known
Oct 05 02:04:45 mediawiki mediawiki-init-start[382]: Cannot connect to database template1: Cannot access the database: Unable to connect to PostgreSQL server: could not translate host name "172.16.0.2:5432" to address: Name or service not known
Oct 05 02:04:45 mediawiki mediawiki-init-start[382]: Cannot connect to database postgres: Cannot access the database: Unable to connect to PostgreSQL server: could not translate host name "172.16.0.2:5432" to address: Name or service not known
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers

@Mic92 (wrote the original code in https://github.com/NixOS/nixpkgs/commit/d9c613d746e0b88ec9afc558368dd5422aff8448)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448766
