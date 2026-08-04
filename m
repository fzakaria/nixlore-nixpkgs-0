From: "edrobertsrayne" <edrobertsrayne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/prowlarr: a custom dataDir is chowned away from the DynamicUser by systemd-tmpfiles, breaking the service while it stays "active"
Date: Tue, 04 Aug 2026 14:35:56 +0000
Message-ID: <549165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549165
X-GitHub-Login: edrobertsrayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`services.prowlarr.dataDir` set to anything other than `/var/lib/prowlarr` produces a configuration that works when the service starts and then breaks, silently, the next time `systemd-tmpfiles` runs — which on a typical machine is every `nixos-rebuild switch/test`, plus every boot.

Once broken, Prowlarr cannot open its SQLite databases. Crucially, the unit **stays `active (running)`** and the web UI keeps answering `200` on `/`, so nothing surfaces the failure. Only `/ping`, which touches the database, reveals it:
```console
$ curl -s -i http://127.0.0.1:9696/ping
HTTP/1.1 500 Internal Server Error
{
  "status": "Error"
}
```
and the journal loops on:
```
System.Data.SQLite (Log): SQLite error (14): os_unix.c:45499: (13) lstat(/var/lib/private/prowlarr/prowlarr.db) -
[Error] TaskExtensions: Task Error
[v2.5.2.5491] code = CantOpen (14), message = System.Data.SQLite.SQLiteException (0x87AF03F3): unable to open database file
   at NzbDrone.Core.Datastore.DbFactory...
```
`(13)` is `EACCES` — a permissions problem, not a missing file. `systemctl restart prowlarr` fixes it until the next `systemd-tmpfiles` run.

### Root cause

The module supports a custom `dataDir` by bind-mounting it onto the `StateDirectory` and pinning it with a tmpfiles rule ([`nixos/modules/services/misc/servarr/prowlarr.nix`](https://github.com/NixOS/nixpkgs/blob/5c474379fca601ff6e61f689fab7c7093bd8e982/nixos/modules/services/misc/servarr/prowlarr.nix#L52-L74), added in #410531):
```nix
serviceConfig = {
  DynamicUser = true;
  StateDirectory = "prowlarr";
  ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
};

tmpfiles.settings."10-prowlarr".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
  user = "root";
  group = "root";
  mode = "0700";
};

mounts = lib.optional isCustomDataDir {
  what = cfg.dataDir;
  where = "/var/lib/private/prowlarr";
  options = "bind";
};
```
The tmpfiles rule and `DynamicUser` fight over the same inode:

1. systemd chowns the `StateDirectory` to the service's dynamic UID when the unit starts. Because of the bind mount, that chown lands on `cfg.dataDir`. Prowlarr works.
2. `systemd-tmpfiles --create` later re-applies `d <dataDir> 0700 root root`. A `d` line **adjusts the ownership of an existing directory**, so `cfg.dataDir` — and therefore `/var/lib/private/prowlarr` — goes back to `root:root 0700`.
3. The running service, still holding the old dynamic UID, can no longer traverse into its own state directory. Every scheduled task fails; the unit never exits, so nothing reports a failure.

The rule names `root` because a `DynamicUser` service has no user to name — so this is not a fixable value, it is the two mechanisms being mutually exclusive.

### Steps to reproduce
```nix
services.prowlarr = {
  enable = true;
  dataDir = "/srv/prowlarr";
};
```
1. `nixos-rebuild switch`, then confirm `curl -s http://127.0.0.1:9696/ping` returns `{"status":"OK"}`.
2. `systemd-tmpfiles --create` (or simply run `nixos-rebuild switch` a second time — activation triggers `systemd-tmpfiles-resetup.service`).
3. `stat -c '%U:%G' /srv/prowlarr` → `root:root`, where it was the dynamic UID a moment earlier.
4. `curl -s -i http://127.0.0.1:9696/ping` → `500`, while `systemctl is-active prowlarr` still says `active` and `/` still returns `200`.

Observed in the wild on a machine with `system.autoUpgrade` enabled: Prowlarr broke daily and a manual restart was the only remedy. The directory's `ctime` matched `systemd-tmpfiles-resetup.service` to the second.

### Expected behaviour

Either a custom `dataDir` keeps working across `systemd-tmpfiles` runs, or the option refuses to evaluate rather than producing a configuration that degrades a few minutes later.

### Possible fixes

- **Drop the ownership fields from the rule.** Leaving `user`/`group` as `-` still creates the directory when missing but never adjusts an existing one, leaving systemd's `StateDirectory` handling as the sole owner. This is the minimal change and is what I applied downstream as a workaround.
- **Give the module a `user`/`group` option** (as `sonarr`/`radarr`/`lidarr` have) and drop `DynamicUser` when a custom `dataDir` is set — those modules generate the same rule with `user = cfg.user` and are unaffected for exactly this reason.
- **Assert instead**, if the bind-mount approach is not worth maintaining. #445983 ("services.prowlarr doesn't use dataDir option", closed as not-planned) suggests the option's history here is already unhappy.

Happy to open a PR for whichever direction maintainers prefer.

### Notes

Reproduced on `26.11.20260730.1559d3d` with `prowlarr` 2.5.2.5491. The module code is unchanged on master at `5c47437`, so this affects unstable and 25.11 — present since #410531 merged 2025-05-26.

cc @NyCodeGHG (author of #410531)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549165
