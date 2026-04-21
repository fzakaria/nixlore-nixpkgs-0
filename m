From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/postgresql: services.postgresql.dataDir must already exist
Date: Tue, 21 Apr 2026 00:54:05 +0000
Message-ID: <511937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511937
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

when setting `services.postgresql.dataDir` to a new directory, it is not created by NixOS. Rather, `postgresql.service` cannot launch because this directory does not exist.

### Steps to reproduce

`{ services.postgresql.dataDir = "/data/postgresql"; }`

### Expected behaviour

The directory will be created.

### Screenshots

_No response_

### Relevant log output

```console
Apr 21 00:37:29 paperless systemd[1]: Starting PostgreSQL Server...
Apr 21 00:37:29 paperless (re-start)[849]: postgresql.service: Failed to set up mount namespacing: /data/postgresql: No such file or directory
Apr 21 00:37:29 paperless (re-start)[849]: postgresql.service: Failed at step NAMESPACE spawning /nix/store/r337dk309qii00i7jm1yixv1ml3pbhky-unit-script-postgresql-pre-start/bin/postgresql-pre-start: No such file or directory
Apr 21 00:37:29 paperless systemd[1]: postgresql.service: Control process exited, code=exited, status=226/NAMESPACE
Apr 21 00:37:29 paperless systemd[1]: postgresql.service: Failed with result 'exit-code'.
Apr 21 00:37:29 paperless systemd[1]: Failed to start PostgreSQL Server.
Apr 21 00:37:29 paperless systemd[1]: postgresql.service: Scheduled restart job immediately on client request, restart counter is at 1.
Apr 21 00:37:29 paperless systemd[1]: Starting PostgreSQL Server...
Apr 21 00:37:29 paperless (re-start)[870]: postgresql.service: Failed to set up mount namespacing: /data/postgresql: No such file or directory
Apr 21 00:37:29 paperless (re-start)[870]: postgresql.service: Failed at step NAMESPACE spawning /nix/store/r337dk309qii00i7jm1yixv1ml3pbhky-unit-script-postgresql-pre-start/bin/postgresql-pre-start: No such file or directory
Apr 21 00:37:29 paperless systemd[1]: postgresql.service: Control process exited, code=exited, status=226/NAMESPACE
Apr 21 00:37:29 paperless systemd[1]: postgresql.service: Failed with result 'exit-code'.
Apr 21 00:37:29 paperless systemd[1]: Failed to start PostgreSQL Server.
Apr 21 00:37:29 paperless systemd[1]: postgresql.service: Scheduled restart job immediately on client request, restart counter is at 2.
Apr 21 00:37:29 paperless systemd[1]: Starting PostgreSQL Server...
Apr 21 00:37:29 paperless (re-start)[891]: postgresql.service: Failed to set up mount namespacing: /data/postgresql: No such file or directory
Apr 21 00:37:29 paperless (re-start)[891]: postgresql.service: Failed at step NAMESPACE spawning /nix/store/r337dk309qii00i7jm1yixv1ml3pbhky-unit-script-postgresql-pre-start/bin/postgresql-pre-start: No such file or directory
Apr 21 00:37:29 paperless systemd[1]: postgresql.service: Control process exited, code=exited, status=226/NAMESPACE
Apr 21 00:37:29 paperless systemd[1]: postgresql.service: Failed with result 'exit-code'.
Apr 21 00:37:29 paperless systemd[1]: Failed to start PostgreSQL Server.
Apr 21 00:37:29 paperless systemd[1]: postgresql.service: Start request repeated too quickly.
Apr 21 00:37:29 paperless systemd[1]: postgresql.service: Failed with result 'exit-code'.
Apr 21 00:37:29 paperless systemd[1]: Failed to start PostgreSQL Server.
```

### Additional context

The exact configuration I tested this with is [here](https://github.com/Zocker1999NET/server/blob/bf6c53672d3b9ea80c48e1da64c75405d697332e/nix/nixos/de.6nw/pve.boreth/paperless/default.nix#L96). This results to `/data/postgres`. `/data` is automatically created by a mount. And e.g. `/data/paperless` is also automatically created by its module.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.20260417.c7f4703`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/x6syzklc01b6hqdbf4dgs2ilg4gs21qh-source`


### Notify maintainers

@Ma27 @thoughtpolice @wolfgangwalther 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511937
