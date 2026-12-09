From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: nextcloud-update-db's ExecCondition runs occ without NEXTCLOUD_CONFIG_DIR
Date: Wed, 09 Dec 2026 17:21:59 +0000
Message-ID: <599938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599938
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nextcloud-update-db.service` logs this on every start:

```text
php[974898]: Cannot write into "config" directory!
php[974898]: This can usually be fixed by giving the web server write access to the config directory.
```

It comes from the unit's `ExecCondition`, which runs occ with `phpCli` directly:

```nix
ExecCondition = "${phpCli} -f ${webroot}/occ status --exit-code";
```

Unlike the `nextcloud-occ` wrapper, that does not set `NEXTCLOUD_CONFIG_DIR`. So occ looks for `config.php` in the
webroot, which is in the store, prints the error above and exits 0. The condition never checks the real instance: the
unit always runs, even when Nextcloud needs an upgrade or is in maintenance mode.

`nextcloud-cron` runs `phpCli` the same way, and the module already sets the variable there, with a note saying why:

```nix
# NOTE: In contrast to the occ wrapper script running phpCli directly will not
#       set NEXTCLOUD_CONFIG_DIR by itself currently.
environment.NEXTCLOUD_CONFIG_DIR = "${datadir}/config";
```

`nextcloud-update-db` needs the same line.

### Steps to reproduce

1. Enable `services.nextcloud` (any version, I've seen it on 34 and 35).
2. Let `nextcloud-setup` finish, so `nextcloud-update-db` starts.
3. `journalctl -u nextcloud-update-db`.

### Expected behaviour

The condition runs against the instance's own `config.php`, and nothing is logged about the config directory.

### Additional context

It has been in my server's journal since at least October (230 times). I'm working around it with:

```nix
systemd.services.nextcloud-update-db.environment.NEXTCLOUD_CONFIG_DIR = "${config.services.nextcloud.datadir}/config";
```

With that the message is gone, and the unit has run clean on my server since. I also checked both ways in a NixOS VM
test: without the variable the journal has the error, with it the unit runs clean.

The unit is unchanged on master.

### System metadata

- system: `"x86_64-linux"`
- host os: NixOS 26.11
- nixpkgs: `nixos-26.11` (c8885d2)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599938
