From: "brambuijs" <brambuijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/netbird: honour per-client ui.enable
Date: Fri, 04 Dec 2026 15:37:32 +0000
Message-ID: <597545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597545
X-GitHub-Login: brambuijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The wrapper derivation inside the client submodule tests `cfg.ui.enable`, which is the top-level `services.netbird.ui.enable`:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/netbird.nix#L331

`cfg` there is `config.services.netbird`, not the client. The per-client option is defined and documented as

> Controls presence of `netbird-ui` wrapper for this NetBird client.

but it is never read, so `services.netbird.clients.<name>.ui.enable = false` does nothing. It reads as a working switch, which is how I lost an afternoon to it: the option value flips to `false` on every host and the system derivation does not change.

## Fix

One line: read `client.ui.enable` instead. `client` is `config` of the submodule (bound at line 140), and the option already defaults to `nixosConfig.services.netbird.ui.enable`, so existing configurations keep their current behaviour and the option starts working.

## Verification

Two clients, top-level `services.netbird.ui.enable = true`, `clients.aan.ui.enable = true` and `clients.uit.ui.enable = false`, listing each client's `wrapper`:

| | `clients.aan.wrapper/bin` | `clients.uit.wrapper/bin` |
|---|---|---|
| before | `netbird-aan` `netbird-ui-aan` | `netbird-uit` **`netbird-ui-uit`** |
| after | `netbird-aan` `netbird-ui-aan` | `netbird-uit` |

So the per-client option now takes effect and a client that does not set it still follows the top-level flag.

Also checked on a real host: with `clients.<name>.ui.enable = false` the system derivation was byte-identical before and after, and only setting the top-level flag changed it. That is the workaround this makes unnecessary.

## Why it matters beyond cosmetics

A hardened client restricts its daemon socket to its own group (`RuntimeDirectoryMode = 0750`). For a directory user (FreeIPA/LDAP) who is in no local group, the tray icon cannot reach the socket and reports a permission error next to a perfectly working mesh. Being able to turn it off per client is the documented way out, and it did not work.

### Things done
- [x] Built and ran the affected module on `x86_64-linux`
- [x] Compared `clients.<name>.wrapper` contents before and after
- [x] Checked that a client without `ui.enable` still follows the top-level default

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597545
base-commit: 3fa1e47a3713cc2024c93823db10ce57e4163810
