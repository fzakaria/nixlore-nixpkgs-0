From: "adamdicarlo" <adamdicarlo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/adguardhome: config corrupted on restart when blocking disabled
Date: Sun, 25 Jan 2026 19:59:24 +0000
Message-ID: <483743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483743
X-GitHub-Login: adamdicarlo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When NixOS's AdGuardHome service starts **during a time when protection is temporarily disabled,** AdGuard's config file is written with a bad format that causes start up to fail.

This happens due to the behavior of `yaml-merge` ([which is run before starting the service](https://github.com/NixOS/nixpkgs/blob/b9045fe034554e9d1a388f812c179ddf8a990b32/nixos/modules/services/networking/adguardhome.nix#L188)). `yaml-merge` rewrites the `protection_disabled_until` date like this:
```diff
-  protection_disabled_until: 2026-01-25T10:01:00.856538-08:00
+  protection_disabled_until: 2026-01-25 10:01:00.856538-08:00
```
The datetime missing the `T` separator is not parseable by AdGuardHome, and it fails to start.

This only happens when protection is disabled during a (re)start, because when protection is NOT disabled, the config file contains:
```yaml
  protection_disabled_until: null
```
which is not changed by `yaml-merge`.

### Steps to reproduce

1. Enable `services.adguardhome` (sample config below)
2. In AdGuardHome's web UI, select "Disable protection" for (e.g.) 1 minute
3. Run `systemctl restart adguardhome`
4. Run `systemctl status adguardhome` to see that the service failed to restart, with an error like this repeating on each try:
    ```
    adguardhome[3049835]: 2026/01/25 11:39:05.636634 [info] AdGuard Home, version v0.107.55
    adguardhome[3049835]: 2026/01/25 11:39:05.637658 [error] parsing configuration file: parsing time "2026-01-25 11:39:58.244245-08:00" as "2006-01-02T15:04:05Z07:00": cannot parse " 11:39:58.244245-08:00" as "T"
    ```
The problem is that the `yaml-merge` command changes the config's `filter.protection_disabled_until` value, putting it into a format that AGH cannot understand.

---

Sample config for AdGuardHome service:
```nix
  services.adguardhome = let
    host = "0.0.0.0";
    port = 5300;
  in {
    enable = true;
    openFirewall = true;
    inherit host port;
    settings = {
      http = {
        address = "${host}:${builtins.toString port}";
      };
    };
  };
  networking.firewall.allowedTCPPorts = [53];
  networking.firewall.allowedUDPPorts = [53];
```
### Expected behaviour

Service should be able to restart cleanly, even when its "disable protection" setting is active

### Screenshots

Activating the "Disable protection" setting:

https://github.com/user-attachments/assets/1b5c1f5d-1a88-4819-9d86-287a0945547e

### Relevant log output
```console

```
### Additional context

This was reported in upstream by another NixOS user: https://github.com/AdguardTeam/AdGuardHome/issues/5817

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`

### Notify maintainers

@numkem @iagocq  @rhoriguchi @Golbinex

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483743
