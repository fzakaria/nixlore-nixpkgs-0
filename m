From: "technoeuphora" <technoeuphora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-tmpfiles: a rule naming a missing user or group is skipped silently
Date: Mon, 30 Nov 2026 01:50:53 +0000
Message-ID: <595324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595324
X-GitHub-Login: technoeuphora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue description

A `systemd.tmpfiles.rules` entry that names a user or group which does not exist is skipped **whole** at
activation, and neither the build nor the switch reports it. The only trace is one line in the journal.

Minimal reproduction — no `users.groups.examplegrp` declared anywhere:

```nix
systemd.tmpfiles.rules = [ "d /var/lib/example-state 0750 root examplegrp -" ];
```

Observed:

- `nixos-rebuild switch` succeeds;
- `systemctl show systemd-tmpfiles-setup.service -p Result -p ExecMainStatus` → `Result=success`,
  `ExecMainStatus=0`;
- the directory `/var/lib/example-state` is **not** created;
- the journal contains: `Failed to resolve group 'examplegrp': Unknown group`.

Expected: the build fails, or at least warns, naming the offending rule.

Impact: this is a silent hole in a configuration path that exists specifically to create directories with
the right owner and mode. A plausible real case is a rule naming a group that looks obvious but does not
exist on the machine — for example a normal user whose primary group is `users` rather than a group named
after the user. The directory is then simply absent; anything that later creates it with `mkdir -p` gives it
different ownership and mode, and nothing reports the difference.

### Proposal

Emit a **warning** from the tmpfiles module at evaluation time for any rule whose user or group token is not
in `config.users.users` / `config.users.groups`.

A warning rather than a hard assertion on purpose: external identities are legitimate in these rules —
LDAP/AD/Samba users, `DynamicUser`, and entries managed outside NixOS — so a hard error would break
configurations that are correct. A warning catches the common typo-shaped mistake without making those
impossible. If a rule's token is a numeric uid/gid it should be ignored by the check.

### Version

NixOS `26.05.20261121.94c3211 (Yarara)`, nixpkgs pinned at that release.

### Searched before filing

NixOS/nixpkgs issues and PRs, terms `tmpfiles unknown group` and `systemd-tmpfiles silent skip user group
missing` — no matching report found.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595324
