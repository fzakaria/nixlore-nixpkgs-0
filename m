From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/postgresql: postgresql-setup never finishes if database is setup as a standby
Date: Thu, 11 Dec 2025 10:22:14 +0000
Message-ID: <469859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469859
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I have two servers: primary and replica, both are using NixOS with postgresql. Replica is doing physical replication of primary, by using `primary_conninfo`, `hot_standby=on` and by having `standby.signal` in the data directory.

Unfortunately, the postgresql-setup script contains this line:

https://github.com/NixOS/nixpkgs/blob/7c53f0670b1c26c6a5bc0e31b55dcfacdd2370bc/nixos/modules/services/databases/postgresql.nix#L914-L921

Which means it will never finish if the server is set up as a replica, which is a problem because then `nixos-rebuild switch` will never finish either. 

### Steps to reproduce

As described above, set up two NixOS hosts where one is a postgresql replica of the other.

### Expected behaviour

I can successfully switch my system even if it's set up as a replica

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I can work around this issue by setting `systemd.services.postgresql-setup.enable = false;`

Another improvement would be to not create the postgresql-setup service when none of the ensure settings are used

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251206.d9bc5c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source`

### Notify maintainers

@NixOS/postgres 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469859
