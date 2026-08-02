From: "edrobertsrayne" <edrobertsrayne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: karakeep module sets dead meilisearch config field experimental_dumpless_upgrade (renamed to upgrade_db in 1.51)
Date: Sun, 02 Aug 2026 23:13:14 +0000
Message-ID: <548609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548609
X-GitHub-Login: edrobertsrayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`nixos/modules/services/web-apps/karakeep.nix` unconditionally sets:

```nix
services.meilisearch = {
  enable = cfg.meilisearch.enable;
  settings.experimental_dumpless_upgrade = lib.mkDefault cfg.meilisearch.experimental_dumpless_upgrade;  # default true
};
```

(`nixos/modules/services/web-apps/karakeep.nix:122-125`)

meilisearch **1.51.0** renamed the config field `experimental_dumpless_upgrade` to `upgrade_db`. The generated `config.toml` no longer parses:

```
Error: TOML parse error at line 1, column 1
  |
1 | db_path = "/var/lib/meilisearch"
  | ^
unknown field `experimental_dumpless_upgrade`
```

`meilisearch.service` crash-loops (`Restart=always`) until it hits `start-limit-hit`, taking down search for every karakeep deployment on nixpkgs with a current meilisearch package.

`nixos/modules/services/search/meilisearch.nix` has already been migrated to the new field name (`upgrade_db = lib.mkDefault true`), but the karakeep module's own copy at line 124 was not updated, so it still emits the dead key regardless of the meilisearch module's fix.

## Steps to reproduce

1. Enable `services.karakeep.enable = true;` (meilisearch sub-option defaults to enabled) with a current nixpkgs where `pkgs.meilisearch` is 1.51.0+.
2. `systemctl status meilisearch` — crash-looping.
3. `journalctl -u meilisearch` shows `unknown field 'experimental_dumpless_upgrade'`.

## Expected behavior

`services.karakeep.meilisearch.experimental_dumpless_upgrade` (or its removal) should track whatever key name `services.meilisearch.settings` currently expects, matching the sibling module's `upgrade_db` migration.

## Additional context

The comment above the option already anticipates this:

```nix
# TODO: remove when this is either handled by karakeep or becomes default
#       in services.meilisearch.
experimental_dumpless_upgrade = lib.mkOption { ... };
```

Suggest either:
- renaming `karakeep.nix:124` to set `settings.upgrade_db` instead (matching the meilisearch module), or
- removing the option entirely and letting `services.meilisearch`'s own default apply.

Worked around downstream by stripping the dead key from the generated config in `preStart`: https://github.com/edrobertsrayne/nix-config/commit/663fa55

## Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
```
- meilisearch package version: 1.51.0
- Affects any `services.karakeep.enable = true` configuration on nixpkgs revisions with meilisearch >= 1.51.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/548609
