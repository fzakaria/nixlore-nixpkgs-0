From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wg-quick: configFile interfaces fail to stop after 10 days of uptime
Date: Sat, 07 Nov 2026 11:50:54 +0000
Message-ID: <584414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584414
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `configFile` set, the wg-quick unit copies the config to `/tmp/<name>.conf` (its `PrivateTmp`) on start, and `preStop` runs `wg-quick down` on that copy. The default `q /tmp … 10d` tmpfiles rule ages the copy out, so after 10 days of uptime stopping the unit fails and the interface stays up. Every later start then fails:
```
wg-quick-wg0-pre-stop: `/tmp/wg0.conf' does not exist
wg-quick-wg0-start:    `wg0' already exists
```
The only way out is a manual `ip link del wg0`.

**Fix:** re-copy `configFile` in `preStop`, or keep the copy in `RuntimeDirectory=` instead of `PrivateTmp`.

**Workaround:** `systemd.tmpfiles.rules = [ "x /tmp/systemd-private-%b-wg-quick-wg0.service-*/tmp/wg0.conf" ];`

Root cause of #228055. Introduced in #171155. NixOS 26.05.20261105.c56a87d, systemd 260.5.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584414
