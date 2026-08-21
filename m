From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/acme: `acme-order-renew-<cert>` sets `RestartSec` but no `Restart=`, so a failed order never retries
Date: Fri, 21 Aug 2026 09:45:11 +0000
Message-ID: <554998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554998
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`acme-order-renew-<cert>.service` [sets `RestartSec`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.nix#L474-L476) but never sets `Restart`, so the interval has nothing to schedule, leaving the self-signed fallback until the daily renew timer.

### Steps To Reproduce

1. Deploy a host with `services.nginx.virtualHosts."<name>".enableACME = true;` where `<name>` does not yet resolve to the host (a first stand-up, a machine whose DNS records are published by the same automation that deploys it, or simply a typo).
2. Let the order fail. `journalctl -u acme-order-renew-<name>` shows the self-signed message.
3. Fix the cause -- publish the record, open port 80, whatever it was.
4. Wait. Nothing happens.

Observed on the unit:
```
$ systemctl cat acme-order-renew-<name>.service | grep -i restart
RestartSec=900
$ systemctl show acme-order-renew-<name>.service -p NRestarts -p ExecMainStatus -p Result
NRestarts=0
ExecMainStatus=10
Result=exit-code
```
`systemctl start acme-order-renew-<name>.service` by hand issues the certificate immediately, confirming the cause had been cleared long before.

### Expected behavior

The order retries on the interval the module already declares, and the name picks up a real certificate once the cause clears -- rather than serving a self-signed one for up to a day.

Assisted-by: Claude:claude-opus-5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554998
