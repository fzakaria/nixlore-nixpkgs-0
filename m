From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services/misc/soft-serve: service does not have permissions to execute hooks
Date: Wed, 11 Mar 2026 07:18:13 +0000
Message-ID: <498748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498748
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

On a fresh install of soft-serve, hooks cannot be run because the files do not appear to be executable by the dynamic user that systemd sets up. I had this working on a previous install, and I've looked through the nixpkgs changes and don't see anything obvious, so maybe this is something on the soft-serve side.

### Steps to reproduce

1. Setup the soft-serve service
2. Create a user
3. Add a public key for the user
4. Set admin permissions on user
5. Create a repo
6. Push up repo
7. See warnings in push logs

### Expected behaviour

Hooks are executable and no warnings are emitted

### Screenshots

_No response_

### Relevant log output

```console
$ git push origin main
Enumerating objects: 1, done.
Counting objects: 100% (1/1), done.
Writing objects: 100% (1/1), 168 bytes | 168.00 KiB/s, done.
Total 1 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
hint: The 'hooks/pre-receive' hook was ignored because it's not set as executable.
hint: You can disable this warning with `git config set advice.ignoredHook false`.
hint: The 'hooks/update' hook was ignored because it's not set as executable.
hint: You can disable this warning with `git config set advice.ignoredHook false`.
hint: The 'hooks/post-receive' hook was ignored because it's not set as executable.
hint: You can disable this warning with `git config set advice.ignoredHook false`.
hint: The 'hooks/post-update' hook was ignored because it's not set as executable.
hint: You can disable this warning with `git config set advice.ignoredHook false`.
To soft:Nix.git
   2ecf26d..33cf0e9  main -> main

$ journalctl -u soft-serve.service
Feb 28 22:55:24 media systemd[1]: Started Soft Serve git server.
Feb 28 22:55:24 media (soft)[843988]: soft-serve.service: Found pre-existing public StateDirectory= directory /var/lib/soft-serve, migrating to /var/lib/private/soft-serve.
Feb 28 22:55:24 media (soft)[843988]: soft-serve.service: Apparently, service previously had DynamicUser= turned off, and has now turned it on.
Feb 28 22:55:24 media soft[843988]: 2026-02-28 22:55:24 INFO migrate: running migration 1. create tables
Feb 28 22:55:24 media soft[843988]: 2026-02-28 22:55:24 INFO migrate: running migration 2. webhooks
Feb 28 22:55:24 media soft[843988]: 2026-02-28 22:55:24 INFO migrate: running migration 3. migrate_lfs_objects
Feb 28 22:55:24 media soft[843988]: 2026-02-28 22:55:24 server: Starting HTTP server addr=:23232
Feb 28 22:55:24 media soft[843988]: 2026-02-28 22:55:24 server: Starting SSH server addr=:23231
Feb 28 22:55:24 media soft[843988]: 2026-02-28 22:55:24 server: Starting Stats server addr=localhost:23233
Feb 28 22:55:24 media soft[843988]: 2026-02-28 22:55:24 server: Starting Git daemon addr=:9418
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260302.c581273`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/gxfq7q8jr2lqzjrc3s8dpx5l2rj9h281-source`

### Notify maintainers

@dadada 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498748
