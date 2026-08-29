From: "chunjiw" <chunjiw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: `paperless-manage` fails with sudo usage error when run as root (regression from #550923)
Date: Sat, 29 Aug 2026 00:40:18 +0000
Message-ID: <557564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557564
X-GitHub-Login: chunjiw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since #550923 (merged 2026-08-14), running `paperless-manage` as root on a system where the module manages its own redis instance (i.e. `settings.PAPERLESS_REDIS` is not set) fails immediately with sudo's usage text:

```
usage: sudo -h | -K | -k | -V
usage: sudo -v [-ABkNnS] [-g group] [-h host] [-p prompt] [-u user]
...
```

The wrapper re-execs itself through sudo when `$USER` is not the paperless user:

```nix
"sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -g ${cfg.group} ${
  lib.optionalString enableRedis " -g " + redisServer.group
} -E'"
```

There are two problems:

1. **Operator precedence.** Function application binds tighter than `+`, so this is `(lib.optionalString enableRedis " -g ") + redisServer.group`, not `lib.optionalString enableRedis (" -g " + redisServer.group)`. With `enableRedis = false` the flag is dropped but the bare group name is still spliced into the command line — and `redisServer.group` is evaluated even though no `services.redis.servers.paperless` exists in that configuration.

2. **sudo takes at most one `-g`.** Even with the parenthesization fixed, the redis-enabled case produces `sudo -u paperless -g paperless -g redis-paperless -E …`, and the second `-g` makes sudo exit with its usage text (trivially reproducible: `sudo -g root -g root true`). More fundamentally, `-g` sets the *primary* group — sudo has no flag to add *supplementary* groups, so this approach cannot grant "paperless's groups plus the redis group" at all.

The systemd units are unaffected (they receive the redis group via unit configuration and never take the wrapper's sudo branch), which is presumably why this wasn't noticed: the NixOS test only asserts the exporter's `ExecStart` *string* and never executes `paperless-manage` as root.

### Steps to reproduce

1. `services.paperless.enable = true;` without setting `settings.PAPERLESS_REDIS`
2. As root: `paperless-manage shell -c 'print(1)'`
3. sudo prints its usage text and exits; no Django command runs

### Expected behavior

`paperless-manage` works when invoked as root, as it did before #550923.

### Possible fix

Drop the `-g` flags from the wrapper and express the requirement as group membership instead, e.g. add `redisServer.group` to the paperless user's `extraGroups` when `enableRedis` — `sudo -u paperless` then picks up all of the user's supplementary groups automatically.

### Metadata

- Introduced by #550923; present on `master` and `nixos-unstable` as of 2026-08-28 (observed on ffb3c9b700e759be2ef13237c9d8f953b32a1e46)
- x86_64-linux, paperless-ngx 3.0.5

### Notify maintainers

@leona-ya @SuperSandro2000 @erikarvstedt (module maintainers), @TheRealGramdalf (author of #550923)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557564
