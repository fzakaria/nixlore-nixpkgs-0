From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wakeOnLan.enable generates an invalid `name=` key in `40-<if>.link` (`.link` `[Match]` matches interface names only via `OriginalName=`)
Date: Sun, 11 Oct 2026 16:27:26 +0000
Message-ID: <572877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572877
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling Wake-on-LAN via
```nix
networking.interfaces.eno1.wakeOnLan.enable = true;
```
produces a `.link` unit whose `[Match]` section contains an invalid `name=` key in addition to the correct `OriginalName=`:
```ini
[Match]
OriginalName=eno1
name=eno1

[Link]
WakeOnLan=magic
```
`udevd` logs a warning on every (re)load (observed on our machine, systemd 261):
```
/etc/systemd/network/40-eno1.link:3: Unknown key 'name' in section [Match], ignoring.
```
On our machine this is functionally harmless — the valid `OriginalName=` still matches and `WakeOnLan=magic` works (verified with WoL wake-ups) — but it is recurring log noise on every udevd reload.

**Steps to reproduce**

On a host using the systemd-networkd backend (`networking.useNetworkd = true`):

1. Set `networking.interfaces.eno1.wakeOnLan.enable = true;` (any interface name).
2. Rebuild and switch.
3. `cat /etc/systemd/network/40-eno1.link` — observe both `OriginalName=` and `name=` lines in `[Match]`.
4. `journalctl -b -u systemd-udevd | grep "Unknown key"` — observe the warning on each udevd (re)load.

Expected: `[Match]` contains only `OriginalName=eno1`, no warning.
Actual: an extra `name=eno1` line and the recurring udevd warning.

**Cause**

Two generators contribute to the same `systemd.network.links."40-<if>"` entry, and both modules are imported via `module-list.nix`:

- `nixos/modules/tasks/network-interfaces.nix` (~line 1825) — the shared generator, whose comment says "Wake-on-LAN configuration is shared by the scripted and networkd backends" — sets the correct `matchConfig.OriginalName = i.name;`
- `nixos/modules/tasks/network-interfaces-systemd.nix` (~line 85) — sets `matchConfig.name = i.name;` (rendered lowercase `name=`, as shown above)

`name`/`Name` is not a valid `[Match]` key for `.link` files — per `systemd.link(5)`, interface names are matched via `OriginalName=` (`Name=` is only valid in `.network` files). This block was added in 4dd357b322 ("nixos/network-interfaces-systemd: support WoL and ProxyARP", 2025-07-04), duplicating what the shared generator already covers, with the wrong key. A follow-up fix e801d5894f corrected the `WakeOnLan` policy join in the same block but left `matchConfig.name` in place.

Evaluated option value confirms both generators merge:
```
$ nix eval .#nixosConfigurations.myhost.config.systemd.network.links.\"40-eno1\".matchConfig
{ OriginalName = "eno1"; name = "eno1"; }
```
(The second generator evaluates under `networking.useNetworkd = true`; we run the networkd backend.)

**Suggested fix**

Remove the `links = mkIf i.wakeOnLan.enable { ... }` block from `interfaceNetworks` in `network-interfaces-systemd.nix`, since the shared generator in `network-interfaces.nix` already covers both backends.

**Metadata**

- Observed on nixos-unstable (26.11pre, rev `151fa4e8ddfdd8dd25d945ad94ed54a13de9f6e4`); the `matchConfig.name` line is still present on current `master` as of 2026-10-10.
- Existing issue #415213 reports a different symptom (WoL policy not applied; its `.link` output shows no `name=` line), so this appears to be a separate regression from 4dd357b322.

Happy to send a PR if the suggested fix looks right.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572877
