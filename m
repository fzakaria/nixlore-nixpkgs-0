From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pocket-id: fails to connect to local postgres database using Unix socket
Date: Sat, 16 Aug 2025 20:00:04 +0000
Message-ID: <434306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434306
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When running pocket-id with with Unix socket authenticated postgres: pocket-id-backend.service fails to start.



### Steps to reproduce

```nix
let
  username = "pocketid"; # The default has a - in it, which isn't a valid unquoted postgres db name
in
{
  services.pocket-id = {
    enable = true;
    user = "${username}"; 
    group = "${username}";
    settings = {
      TRUST_PROXY = true;
      DB_PROVIDER = "postgres";
      DB_CONNECTION_STRING = "host=/run/postgres user=${username} database=${username}";
      KEYS_STORAGE = "database";
      ENCRYPTION_KEY_FILE = ./path/to/keyfile;
    };
  };

  services.postgresql = {
    enable = true;
    ensureUsers = [{
      name = "${config.services.pocket-id.user}";
      ensureDBOwnership = true;
    }]; 
    ensureDatabases = userDbs;
  };
}
```

### Expected behaviour

Pocket-id can connect to the local postgres database

### Screenshots

_No response_

### Relevant log output

```console
[error] failed to initialize database, got error failed to connect to `user=pocketid database=pocketid`: /run/postgresql/.s.PGSQL.5432 (/run/postgresql): dial error: dial unix /run/postgresql/.s.PGSQL.5432: socket: address family not supported by protocol
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250813.3385ca0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - channels(gy): `""`
 - nixpkgs: `/nix/store/cfzjjbkm6p6whq10ha83dqv6j0ipp8fn-source`



### Notify maintainers

@gepbird 
@ymstnt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434306
