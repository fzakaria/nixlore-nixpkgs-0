From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alphai-tui: init at 0.36.0
Date: Mon, 21 Sep 2026 17:26:52 +0000
Message-ID: <562488.c5764687177@nixpkgs.nixlore.dev>
In-Reply-To: <562488@nixpkgs.nixlore.dev>
References: <562488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562488#issuecomment-5764687177
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562488`
Commit: `9584e5c41a7b6a46b6175f0779e4bbd0ad8ee01c`

---
### `aarch64-darwin`

  ✅ 1 package built:

- alphai-tui

---

Built on aarch64-darwin, ran the TUI, and `--version` reports 0.22.0. Also checked:

- `bin/alphai-tui` is the only binary, so `mainProgram` is right
- `license = mit` matches upstream
- `CHANGELOG.md` exists at `v0.22.0`, so the `meta.changelog` link resolves

Two suggestions, neither blocking:

- **Consider bumping to 0.24.0 before merge.** This PR packages 0.22.0 (tagged 2026-09-11), but upstream has since released 0.23.0 and 0.24.0 (2026-09-17). Landing an init at the current version avoids an immediate follow-up bump — and since you're the upstream author, it should be a quick change.
- The `description` is 148 characters, well above the usual length (median ~68 in `pkgs/by-name`). Something like `"Bloomberg-style stock dashboard for the terminal"` as the description, with the feature list moved to `longDescription`, would read better in search results and `nix-env` output.

Nothing else stood out — `__structuredAttrs` is set, `passthru.updateScript` is there, `versionCheckHook` works with the default `--version`, and the maintainer entry is in the right alphabetical position.
