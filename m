From: "claudiofreitas" <claudiofreitas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperless: Can't run paperless-manage document_importer due to paperless user not being a member of redis-paperless group
Date: Sat, 01 Nov 2025 10:49:39 +0000
Message-ID: <457512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457512
X-GitHub-Login: claudiofreitas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am migrating paperless installation from a previous NixOS system to my current one.
I updated the previous system to the latest and exported the data, so the exported data would be from the latest paperless version (2.19.3).

I did not have paperless into the newest NixOS system yet, so I installed it and tried to import the data, only to realise I forgot to update the flake package to the latest, so the paperless version would not match. Still the import seemed to work (no error in the terminal).
Looking at my flake.lock diffs, I was in nixpkgs commit hash `5e2a59a5b1a82f89f2c7e598302a9cacebb72a67`. This seems to be paperless v2.18.4.
I executed the import like this:
```sh
sudo -u paperless paperless-manage document_importer /mount/paperless-restore/backup-2025-11-01_175548
```

I decided to update paperless to latest version and try again to be on the safe side.
After running `nix flake update`, my nixpkgs commit hash is `2fb006b87f04c4d3bdf08cfdbc7fab9c13d94a15` looking at the diff.
I removed the `/var/lib/paperless/` directory (the [Paperless documentation](https://docs.paperless-ngx.com/administration/#importer) says the import should be performed only on clean installations) and rebuilt the system.
Then I tried to run 
```sh
sudo -u paperless paperless-manage document_importer /mount/paperless-restore/backup-2025-11-01_175548
```
again to import my backup, but this time it failed with permission error.

The error ends with
```
Error 13 connecting to /run/redis-paperless/redis.sock. Permission denied.
```

I did some troubleshoot:
```
ls /run/redis-paperless/redis.sock -la
srw-rw---- 1 redis-paperless redis-paperless 0 Nov  1 18:28 /run/redis-paperless/redis.sock

groups paperless
paperless : paperless
```

I try to add paperless inside the redis-paperless group and run import again, this time it succeeds.
```sh
sudo usermod -aG redis-paperless paperless
```

So I guess some change between hash `5e2a59a5b1a82f89f2c7e598302a9cacebb72a67` and `2fb006b87f04c4d3bdf08cfdbc7fab9c13d94a15` of nixos-unstable might have removed the `paperless` user from `redis-paperless` group or something like this.

### Steps to reproduce

1. Enable `paperless` service.

2. Import previously-saved backup using
```sh
sudo -u paperless paperless-manage document_importer /path/to/paperless-backup-folder
```

**Expected**

3. The backup to be successfully imported.

**Actual**

3. The backup fails with permission error.

```
Error 13 connecting to /run/redis-paperless/redis.sock. Permission denied.
```

### Expected behaviour

The backup to be successfully imported.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.56, NixOS, 25.11 (Xantusia), 25.11.20251031.2fb006b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xjjq52iwslhz6lbc621a31v0nfdhr5ks-source`

### Notify maintainers

@leona
@SuperSandro2000
@erikarvstedt
@atemu
@theuni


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
GitHub: https://github.com/NixOS/nixpkgs/issues/457512
