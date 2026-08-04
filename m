From: "eva-nebot" <eva-nebot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?services.prefect:_web_UI_not_served_=E2=80=94_static_files_not_?= =?utf-8?q?bundled_in_Prefect_3.x_and_not_downloaded_by_module?=
Date: Tue, 04 Aug 2026 21:33:05 +0000
Message-ID: <549308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549308
X-GitHub-Login: eva-nebot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

The `services.prefect` NixOS module (`nixos/modules/services/scheduling/prefect.nix`) does not serve the Prefect web UI. The server starts and the REST API is reachable, but navigating to the web interface returns nothing.

## Root cause

In Prefect 3.x, UI static files are **no longer bundled with the Python package**. They must now be downloaded separately via `prefect server ui download`.

The module sets:

```nix
Environment = [
  "PREFECT_UI_STATIC_DIRECTORY=%S/prefect-server"
  ...
];
```

This points to the systemd `StateDirectory` (`/var/lib/prefect-server`), which is empty on first start. Prefect 3 checks for a sentinel file `UI_SERVE_BASE` inside that directory before mounting the UI bundle ([`server.py`](https://github.com/PrefectHQ/prefect/blob/3.7.0/src/prefect/server/api/server.py)):

```python
UI_STATIC_REFERENCE_FILE_NAME = "UI_SERVE_BASE"

def _looks_like_ui_static_bundle(static_dir: str) -> bool:
    return os.path.exists(os.path.join(static_dir, UI_STATIC_REFERENCE_FILE_NAME))
```

Since no UI files are ever placed there, the interface is silently absent.

## Affected versions

- `nixos-25.05` (pinned to `51fe96f9107566e6b8eeb7fc4ba696c01e548b04`)
- `master` (prefect 3.7.0, same module in both)

## Steps to reproduce

1. Enable `services.prefect` with a valid `baseUrl` and `host`/`port`
2. Start the service — it starts cleanly with no errors
3. Navigate to the configured URL — API responds at `/api`, but the web UI is absent

## Proposed fix

**A (hermetic):** Add a fixed-output derivation that fetches the UI bundle for the matching Prefect version and passes its store path to `PREFECT_UI_STATIC_DIRECTORY`.

**B (simpler):** Add an `ExecStartPre` that runs `prefect server ui download` to populate the state directory before `prefect server start`.

## Additional issues in the module

The module also contains an unresolved `TODO`:

```nix
# TODO all my efforts to setup the database url
# have failed with some unable to open file
```

This suggests the PostgreSQL connection URL wiring is also untested/broken, and the module was merged before full validation.

## References

- Module: `nixos/modules/services/scheduling/prefect.nix`
- Package: `pkgs/development/python-modules/prefect/default.nix`
- Relevant Prefect source: `PrefectHQ/prefect` → `src/prefect/server/api/server.py`, function `_looks_like_ui_static_bundle`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549308
