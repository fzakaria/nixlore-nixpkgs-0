From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/home-assistant: openFirewall reads removed `config.http.server_port` option, breaking evaluation
Date: Sun, 09 Aug 2026 01:33:19 +0000
Message-ID: <550666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550666
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`2aae0d9bf9b8` (home-assistant: 2026.7.4 -> 2026.8.0, #549606) removed the `services.home-assistant.config.http.server_host` / `server_port` options, but `networking.firewall.allowedTCPPorts` still reads `cfg.config.http.server_port` unconditionally when `openFirewall` is set:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/home-automation/home-assistant.nix#L859-L861
```nix
networking.firewall.allowedTCPPorts = mkMerge [
  (mkIf cfg.openFirewall [ cfg.config.http.server_port ])
```
`server_port` used to carry `default = 8123`, so this always resolved. With the option gone, any configuration that sets `openFirewall = true` without spelling out `config.http.server_port` fails to evaluate.

This is in direct tension with the 26.11 release note added for the same change (`nixos/doc/manual/release-notes/rl-2611.section.md`):

> Home Assistant 2026.8.0 migrated its HTTP configuration from YAML into the frontend. After upgrading, any options configured under `services.home-assistant.config.http` can be removed.

Following that advice while keeping `openFirewall = true` breaks evaluation.

### Steps to reproduce
```nix
services.home-assistant = {
  enable = true;
  extraComponents = [ "default_config" ];
  config.default_config = { };
  openFirewall = true;
};
```
```
$ nix eval .#nixosConfigurations.<host>.config.system.build.toplevel.drvPath
error:
       … while evaluating the option `networking.firewall.allowedTCPPorts':
       … while evaluating definitions from `nixos/modules/services/home-automation/home-assistant.nix':
       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'server_port' missing
       at nixos/modules/services/home-automation/home-assistant.nix:860:32:
          859|     networking.firewall.allowedTCPPorts = mkMerge [
          860|       (mkIf cfg.openFirewall [ cfg.config.http.server_port ])
             |                                ^
```
Adding `config.http.server_port = 8123;` back works around it, but that is the YAML setting the release note says to drop.

### Expected behavior

`openFirewall = true` keeps working without a declared `config.http.server_port`, falling back to Home Assistant's own default of 8123 — e.g.
```nix
(mkIf cfg.openFirewall [ (cfg.config.http.server_port or 8123) ])
```
Two related loose ends from the same commit:

- `mkRenamedOptionModule [ "services" "home-assistant" "port" ] [ "services" "home-assistant" "config" "http" "server_port" ]` (line 301-304) now points at an option that no longer exists. The freeform config still accepts the value, so it functions, but the rename target is stale.
- `nixos/tests/home-assistant.nix` never sets `openFirewall`, which is why this got through CI. Worth covering if the fallback lands.

### Additional context

Only affects unstable — `release-26.05`'s newest commit on this file predates the removal.

### Notify maintainers

@mweinelt

### Metadata

Encountered on `nixos-unstable` at `f13ff45afd1bb73e640eaa08a7066dbed07e3238`; the offending commit `2aae0d9bf9b8` is still the newest commit on this file on `master`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550666
