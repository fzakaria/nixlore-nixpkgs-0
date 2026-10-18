From: "0x5t4l1n" <0x5t4l1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] open-webui: set PYTHONPATH so subprocesses can find dependencies
Date: Sun, 18 Oct 2026 13:25:35 +0000
Message-ID: <575605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575605
X-GitHub-Login: 0x5t4l1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Open WebUI spawns subprocesses at runtime (e.g. the RRULE validator used by the **Automations** feature). These subprocesses do not inherit the Python path configured via `site.addsitedir` in the Nix wrapper, so any import they need — including `rrule` from `dateutil` — fails silently, and users see:

```
{"error": "Invalid schedule: Invalid RRULE: "}
```

Resolves #574466.

## Fix

Add `--set PYTHONPATH ${python3Packages.makePythonPath finalAttrs.dependencies}` to `makeWrapperArgs`. The environment variable is inherited by child processes, giving them access to the full runtime dependency tree.

This follows the same approach used for `textext` in #544320.

## Testing

Tested by the issue reporter: setting `PYTHONPATH` manually resolves the error. A clean Nix build of the fixed derivation produces a wrapper that exports the correct `PYTHONPATH`.

---

Cc @shivaraj-bh @codgician

> Assisted-by: Claude Opus 4.6

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575605
base-commit: 4a104e2e7339d568063358ed566ae963d3defb1c
