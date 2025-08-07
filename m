From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pgbackrest: Default configuration issues
Date: Thu, 07 Aug 2025 01:31:19 +0000
Message-ID: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

## Issue 1:

`services.postgres` runs with `UMask = "027"` (assuming group read is enabled).
This means all files created by the service are not writable by the `postgres` group.
When `services.pgbackrest` is enabled, it sets up the archive-push command which causes `postgres` to write to `/var/lib/pgbackrest/archive/default`. Then enabling expiry with `retention-full = 1` or similar causes scheduled backs to fail since the service is unable to delete the created WAL archives.

This can be worked around in a few ways, but an easy one is to set the sticky permissions bit on `/var/lib/pgbackrest/archive/default` with `systemd.tmpfiles`, to ensure PostgreSQL creates the archived WAL files with group write permissions.

## Issue 2:

By default, `postgres` runs with systemd sandboxing options, preventing the process from accessing many system paths.
As a result, enabling `services.pgbackrest` should add `serviceConfig.ReadWritePaths = "/var/lib/pgbackrest/archive"` or similar, depending on the local backup path.

### Steps to reproduce

Setup postgres + pgbackrest

```nix
{
  services.postgres.enable = true;
  services.pgbackrest = {
    enable = true;
    repos.localhost.path = "/var/lib/pgbackrest";
  }
}
```

### Expected behaviour

The default configuration should be usable without configuration.

### Screenshots

_No response_

### Relevant log output

```console
$ # Issue 2
$ journalctl -eu postgresql
Aug 06 18:31:36 spectre systemd[1]: Started PostgreSQL Server.
Aug 06 18:36:36 spectre postgres[1139548]: [1139548] LOG:  checkpoint starting: time
Aug 06 18:36:43 spectre postgres[1139548]: [1139548] LOG:  checkpoint complete: wrote 71 buffers (0.4%); 0 WAL file(s) added, 0 removed, 1 recycled; write=6.939 s, sync=0.009 s, total=6.976 s; sync files=45, longest=0.004 s, average=0.001 s; distance=320 kB, estimate=320 kB
Aug 06 18:39:59 spectre postgres[1139548]: [1139548] LOG:  checkpoint starting: immediate force wait
Aug 06 18:39:59 spectre postgres[1147215]: 2025-08-06 18:39:59.146 P00   INFO: archive-push command begin 2.55.1: [pg_wal/000000010000000C000000C1] --cmd=/nix/store/kld2c0h87rqwfbk3sx9qhlr6zxirq4sp-pgbackrest-2.55.1/bin/pgbackrest --cmd-ssh=/nix/store/b911r5wkd6dj5rk6796p1waf6wks3qj4-openssh-10.0p2/bin/ssh --exec-id=1147215-33865927 --log-level-console=info --log-level-file=off --pg1-path=/var/lib/postgresql/15 --repo1-path=/var/lib/pgbackrest --stanza=default
Aug 06 18:39:59 spectre postgres[1147215]: 2025-08-06 18:39:59.156 P00  ERROR: [103]: unable to find a valid repository:
Aug 06 18:39:59 spectre postgres[1147215]:                                     repo1: [FileOpenError] unable to load info file '/var/lib/pgbackrest/archive/default/archive.info' or '/var/lib/pgbackrest/archive/default/archive.info.copy':
Aug 06 18:39:59 spectre postgres[1147215]:                                     FileOpenError: unable to open file '/var/lib/pgbackrest/archive/default/archive.info' for read: [13] Permission denied
Aug 06 18:39:59 spectre postgres[1147215]:                                     FileOpenError: unable to open file '/var/lib/pgbackrest/archive/default/archive.info.copy' for read: [13] Permission denied
Aug 06 18:39:59 spectre postgres[1147215]:                                     HINT: archive.info cannot be opened but is required to push/get WAL segments.
Aug 06 18:39:59 spectre postgres[1147215]:                                     HINT: is archive_command configured correctly in postgresql.conf?
Aug 06 18:39:59 spectre postgres[1147215]:                                     HINT: has a stanza-create been performed?
Aug 06 18:39:59 spectre postgres[1147215]:                                     HINT: use --no-archive-check to disable archive checks during backup if you have an alternate archiving scheme.
Aug 06 18:39:59 spectre postgres[1147215]: 2025-08-06 18:39:59.156 P00   INFO: archive-push command end: aborted with exception [103]
Aug 06 18:39:59 spectre postgres[1139555]: [1139555] LOG:  archive command failed with exit code 103


$ # Issue 1
$ sudo -u pgbackrest pgbackrest --stanza=default backup --type=full
$ journalctl -e
Aug 06 18:59:15 spectre pgbackrest[1149783]: 2025-08-06 18:59:15.478 P00   INFO: stanza-create command begin 2.55.1: --cmd=/nix/store/kld2c0h87rqwfbk3sx9qhlr6zxirq4sp-pgbackrest-2.55.1/bin/pgbackrest --cmd-ssh=/nix/store/b911r5wkd6dj5rk6796p1waf6wks3qj4-openssh-10.0p2/bin/ssh --exec-id=1149783-9ad6e27c --log-level-console=info --log-level-file=off --pg1-path=/var/lib/postgresql/15 --pg1-user=postgres --repo1-path=/var/lib/pgbackrest --stanza=default
Aug 06 18:59:15 spectre pgbackrest[1149783]: 2025-08-06 18:59:15.485 P00   INFO: stanza-create for stanza 'default' on repo1
Aug 06 18:59:15 spectre pgbackrest[1149783]: 2025-08-06 18:59:15.485 P00   INFO: stanza 'default' already exists on repo1 and is valid
Aug 06 18:59:15 spectre pgbackrest[1149783]: 2025-08-06 18:59:15.485 P00   INFO: stanza-create command end: completed successfully (11ms)
Aug 06 18:59:15 spectre pgbackrest[1149786]: 2025-08-06 18:59:15.511 P00   INFO: backup command begin 2.55.1: --cmd=/nix/store/kld2c0h87rqwfbk3sx9qhlr6zxirq4sp-pgbackrest-2.55.1/bin/pgbackrest --cmd-ssh=/nix/store/b911r5wkd6dj5rk6796p1waf6wks3qj4-openssh-10.0p2/bin/ssh --exec-id=1149786-46d854bd --log-level-console=info --log-level-file=off --pg1-path=/var/lib/postgresql/15 --pg1-user=postgres --repo1-path=/var/lib/pgbackrest --repo1-retention-full=2 --repo1-retention-full-type=count --stanza=default --start-fast --type=full
Aug 06 18:59:15 spectre pgbackrest[1149786]: 2025-08-06 18:59:15.519 P00   INFO: execute non-exclusive backup start: backup begins after the requested immediate checkpoint completes
Aug 06 18:59:15 spectre pgbackrest[1149786]: 2025-08-06 18:59:15.591 P00   INFO: backup start archive = 000000010000000C000000CC, lsn = C/CC000028
Aug 06 18:59:15 spectre pgbackrest[1149786]: 2025-08-06 18:59:15.591 P00   INFO: check archive for prior segment 000000010000000C000000CB
Aug 06 19:00:21 spectre pgbackrest[1149786]: 2025-08-06 19:00:21.703 P00   INFO: execute non-exclusive backup stop and wait for all WAL segments to archive
Aug 06 19:00:21 spectre pgbackrest[1149786]: 2025-08-06 19:00:21.741 P00   INFO: backup stop archive = 000000010000000C000000CC, lsn = C/CC0048D8
Aug 06 19:00:21 spectre pgbackrest[1149786]: 2025-08-06 19:00:21.757 P00   INFO: check archive for segment(s) 000000010000000C000000CC:000000010000000C000000CC
Aug 06 19:00:21 spectre pgbackrest[1149786]: 2025-08-06 19:00:21.929 P00   INFO: new backup label = 20250806-185915F
Aug 06 19:00:22 spectre pgbackrest[1149786]: 2025-08-06 19:00:22.088 P00   INFO: full backup size = 723.6MB, file total = 6766
Aug 06 19:00:22 spectre pgbackrest[1149786]: 2025-08-06 19:00:22.089 P00   INFO: backup command end: completed successfully (66582ms)
Aug 06 19:00:22 spectre pgbackrest[1149786]: 2025-08-06 19:00:22.089 P00   INFO: expire command begin 2.55.1: --cmd=/nix/store/kld2c0h87rqwfbk3sx9qhlr6zxirq4sp-pgbackrest-2.55.1/bin/pgbackrest --cmd-ssh=/nix/store/b911r5wkd6dj5rk6796p1waf6wks3qj4-openssh-10.0p2/bin/ssh --exec-id=1149786-46d854bd --log-level-console=info --log-level-file=off --repo1-path=/var/lib/pgbackrest --repo1-retention-full=2 --repo1-retention-full-type=count --stanza=default
Aug 06 19:00:22 spectre pgbackrest[1149786]: 2025-08-06 19:00:22.108 P00  ERROR: [060]: repo1: unable to remove '/var/lib/pgbackrest/archive/default/15-1/000000010000000C/000000010000000C000000C1-45dceb14cb115773b92194f2ba73804be24cf31e.gz': [13] Permission denied
Aug 06 19:00:22 spectre pgbackrest[1149786]: 2025-08-06 19:00:22.108 P00  ERROR: [104]: expire command encountered 1 error(s), check the log file for details
Aug 06 19:00:22 spectre pgbackrest[1149786]: 2025-08-06 19:00:22.108 P00   INFO: expire command end: aborted with exception [104]
```

### Additional context

My workaround is:

```nix
{
  systemd.postgresql.serviceConfig.ReadWritePaths = ["/var/lib/pgbackrest/archive/default"];
  systemd.tmpfiles.rules = ["d /var/lib/pgbackrest/archive/default 2770 pgbackrest pgbackrest - -"];
  users.users.pgbackrest.homeMode = "770";
}
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250804.ce01dae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/5jrv34dcsm9zjl666ann69sw5k4rv30w-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431640
