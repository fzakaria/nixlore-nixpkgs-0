From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtdeclarative: QML disk cache still serves stale bytecode for content loaded via /run/current-system (sddm greeter)
Date: Thu, 16 Jul 2026 13:02:08 +0000
Message-ID: <541178.c4992167394@nixpkgs.nixlore.dev>
In-Reply-To: <541178@nixpkgs.nixlore.dev>
References: <541178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541178#issuecomment-4992167394
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@outfoxxed happy to test the patch on real sddm hardware whenever it's ready — I have the exact setup that reproduces this:

- `services.displayManager.sddm` with `wayland.enable = true`, `wayland.compositor = "kwin"`
- a custom QML theme installed as a NixOS module, so the greeter loads it via `ThemeDir = /run/current-system/sw/share/sddm/themes/<theme>` (the stable symlink path — this is what slips past the `startsWith("/nix/store")` guard)

My config, for reference: [rokokol/huix — nixos/services/desktop/sddm.nix](https://github.com/rokokol/huix/blob/master/nixos/services/desktop/sddm.nix)

Repro I use, in case it helps:

1. Log in to the greeter once to populate `/var/lib/sddm/.cache/qmlcache`.
2. Edit a visible string in the theme's `.qml`, `nixos-rebuild switch`.
3. `systemctl restart display-manager` (or reboot). The greeter still renders the **old** string.
4. `rm -rf /var/lib/sddm/.cache` before the restart → new string appears. `QML_DISABLE_DISK_CACHE=1` in `GreeterEnvironment` also fixes it.

Note `sddm-greeter --test-mode --theme /nix/store/<hash>-...` does **not** reproduce, because there the path really is under `/nix/store` (caught by the guard, and unique per rebuild) — the bug only shows on the actual greeter that loads via `/run/current-system`.

Point me at a branch/commit and I'll build qt6 with the patch and confirm on the real login screen.
