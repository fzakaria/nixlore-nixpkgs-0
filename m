From: "alirezamirsepassi" <alirezamirsepassi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Sat, 11 Apr 2026 17:46:15 +0000
Message-ID: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038
X-GitHub-Login: alirezamirsepassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit this on nixos-25.11 setting up `services.crowdsec` with a journalctl acquisition for kernel drop logs. The datasource reads zero lines and shuts down within a second of starting. From the outside it looks perfectly healthy: `systemctl status crowdsec` says active, LAPI is listening, bouncers are registered, CAPI is pulling the community blocklist. `cscli metrics show acquisition` is just empty.

Took me an embarrassing amount of time to figure out what was going on because nothing in `systemctl` points at the cause.

## What's going on

1. The module adds `systemd-journal` to the crowdsec user via `users.users.<cfg.user>.extraGroups` at [line 965 of `nixos/modules/services/security/crowdsec.nix`](https://github.com/NixOS/nixpkgs/blob/release-25.11/nixos/modules/services/security/crowdsec.nix#L965). That's the standard way to grant read access to the journal.

2. The same module sets `PrivateUsers = true` on the main service at [line 783](https://github.com/NixOS/nixpkgs/blob/release-25.11/nixos/modules/services/security/crowdsec.nix#L783).

3. `PrivateUsers=true` puts the process into a user namespace where only the primary `User=` and `Group=` get mapped. Supplementary groups inherited from `/etc/group` are not. Inside the namespace, `getgroups()` returns the overflow sentinel `4294967295` instead of `62` (systemd-journal).

4. The agent launches `journalctl --follow -n 0 _TRANSPORT=kernel` as a subprocess. journalctl checks whether it can see all unit messages, finds only the overflow sentinel, and prints its standard hint to stderr:

   ```
   Hint: You are currently not seeing messages from other users and the system.
   Users in groups '4294967295', 'systemd-journal' can see all messages.
   ```
5. The crowdsec agent's journalctl datasource picks up the stderr output and shuts itself down:

   ```
   level=info msg="journalctl datasource journalctl-_TRANSPORT=kernel stopping" src="journalctl-_TRANSPORT=kernel" type=journalctl
   ```
From outside the namespace everything looks right. `/proc/$(pidof crowdsec)/status` reports `Groups: 62 999`, `ps -eo supgrp` shows `systemd-journal,crowdsec`. Only the subprocess inside the namespace ever sees the empty view, and it gives up silently.

## Minimum reproducer
```nix
{
  services.crowdsec = {
    enable = true;

    settings = {
      general.api.server = {
        enable = true;
        listen_uri = "127.0.0.1:8080";
      };
      lapi.credentialsFile = "/var/lib/crowdsec/state/local_api_credentials.yaml";
    };

    hub.collections = [ "crowdsecurity/iptables" ];

    localConfig.acquisitions = [
      {
        source = "journalctl";
        journalctl_filter = [ "_TRANSPORT=kernel" ];
        labels.type = "syslog";
      }
    ];
  };
}
```
After `nixos-rebuild switch`, `cscli metrics show acquisition` returns an empty table no matter how many kernel events happen. `journalctl -u crowdsec --since '1 minute ago'` shows the datasource starting and stopping within the same timestamp.

## Workarounds

Two that work.

The quick one disables the namespace on the main service:
```nix
systemd.services.crowdsec.serviceConfig.PrivateUsers = lib.mkForce false;
```
This loses the user-namespace isolation but the other sandboxing (NoNewPrivileges, ProtectSystem=strict, PrivateTmp, ProtectKernelModules, RestrictNamespaces, SystemCallFilter, the capability boundary) all stay in effect.

The cleaner one declares the group at the service level instead of the user level, because systemd's `SupplementaryGroups=` directive is namespace-aware while `/etc/group` is not:
```nix
systemd.services.crowdsec.serviceConfig.SupplementaryGroups = [ "systemd-journal" ];
```
The second one preserves `PrivateUsers=true` and makes the group visible inside the namespace, which seems like the right module-level fix: move the journal group off `users.users.<cfg.user>.extraGroups` and onto `systemd.services.crowdsec.serviceConfig.SupplementaryGroups`.

## Related

This is mentioned in passing in the testing notes on #446307 (the in-progress crowdsec module refactor), but I couldn't find a dedicated issue for it, and #446307 has been open for about seven months without a clear path to merging. Filing separately so it can be picked up on its own.

Happy to send a PR for the `SupplementaryGroups` approach if that sounds right.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509038
