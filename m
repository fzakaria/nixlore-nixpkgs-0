From: "queeup" <queeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: restic: --no-cache option is not working
Date: Mon, 29 Dec 2025 12:07:39 +0000
Message-ID: <475016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475016
X-GitHub-Login: queeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I am trying to use the `--no-cache` option to prevent cache directory creation during backup. However, the cache directory under `/var/cache/` is still being created.


### Steps to reproduce

Add the `--no-cache` option to `extraBackupArgs` and start a backup; then, check if the `/var/cache/restic-backups-*` directory is created.

### Expected behaviour

If I use the `--no-cache` option in `extraBackupArgs`, cache creation should be disabled.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I can only prevent cache directory creation by add `--no-cache` option to `extraBackupArgs` and then modifying the systemd service.

```nix
{ lib };
{
  systemd.services."restic-backups-myhost" = {
    environment = { RESTIC_CACHE_DIR = lib.mkForce ""; };
    serviceConfig = { CacheDirectory = lib.mkForce ""; };
  };
}
```

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.2679.9ef261221d1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/3gnaxgzgzbbrca1rcl87b2bwf6v4g7mw-nixos-25.11/nixos`

### Notify maintainers

@mbrgm, @djds, @dotlambda, @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475016
