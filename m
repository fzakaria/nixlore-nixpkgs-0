From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: systemd-run in nextcloud-occ may leak secrets to the journal
Date: Sat, 25 Apr 2026 20:56:55 +0000
Message-ID: <513470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513470
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

nextcloud-occ may use systemd-run to execute the occ script.
There are various occ commands that require a secret to be passed via arguments.
systemd-run logs the full command with all arguments to the journal like this: `systemd[1]: Starting [systemd-run] /nix/store/vzx1mi9c0xfadmsm9dhd83d005cb1qs9-coreutils-9.8/bin/env NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config /nix/store/v60a5rm67h2xfl6fsbm97h61vxyqmjp5-php-with-extensions-8.4.20/bin/php occ config:app:set user_oidc allow_multiple_user_backends --type string --value 0...` (it is cut off in this case and doesn't leak the secret, but I have other shorter commands that leak the secret to the journal this way).
The systemd-run `--quiet` option unfortunately doesn't suppress these logs in the journal.

### Steps to reproduce

1. `journalctl -f | grep systemd-run`
2. `nextcloud-occ status`

### Expected behaviour

The arguments should not be logged to the journal where they can be extracted by an attacker.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.82, NixOS, 25.11 (Xantusia), 25.11.20260421.10e7ad5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/ds6zw8983xm46y10dq7aswqkgmry968q-source`

### Notify maintainers

@bachp @britter @dotlambda @Ma27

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
GitHub: https://github.com/NixOS/nixpkgs/issues/513470
