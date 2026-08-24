From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Mon, 24 Aug 2026 11:50:02 +0000
Message-ID: <551713.c5394773607@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5394773607
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS x86_64-linux, GNOME 50 Wayland session, NVIDIA proprietary 595.71.05 (dGPU only, no PRIME) — vendored this PR's four files unchanged into my 26.05 flake:

- Bumped `source.json` to 26.818.61809 (what the apt repo serves today, all three arches): the expression works as-is and the detect-libc `postPatch` still applies — the pattern is still unique in the asar and the replacement is still same-length.
- App runs fine: login, several agent sessions, bundled-plugins cache populated and reused, empty crashpad dirs, hardware GL on the proprietary driver (`libGLX_nvidia` mapped in the GPU process). No SIGILL.
- `passthru.updateScript` note: `nix hash convert` doesn't exist on Lix; harmless for nixpkgs CI, just a heads-up for Lix users running it by hand (`nix-prefetch-url` + `nix hash to-sri` works).

One behavioral data point on the launcher: the `NIXOS_OZONE_WL` block has no effect on this app. With the three flags present in argv and `WAYLAND_DISPLAY` set, the GPU child still comes up `--ozone-platform=x11` — OpenAI's Electron fork defaults to XWayland in Wayland sessions and ignores `--ozone-platform-hint`. Their docs (learn.chatgpt.com/docs/linux/linux-app) confirm native Wayland only engages via an explicit `--ozone-platform=wayland` and is experimental (focus/shortcuts caveats). Might be worth dropping the block, or switching it to the explicit flag.

A few findings from reviewing the launcher/package against the extracted 26.818.61809 deb — none blocking, happy to expand on any:

- `launcher.nix:43-49` — the obsolete-cache sweep `rm -rf`s the published cache of a *still-running* instance: relaunching after the store path changed (version bump, or any runtime-dep rebuild, since the key hashes `$CHATGPT_RESOURCES_SOURCE`) deletes the old key's tree while the running app still points at it via `CODEX_ELECTRON_BUNDLED_PLUGINS_RESOURCES_PATH` (the app reads that env var with no existence check, and the second-instance handoff doesn't transfer the new path). Same loop also causes a full plugins re-copy on every launch when two generations alternate (e.g. rollback testing).
- `launcher.nix:21` — staging dirs orphaned by SIGKILL/power loss are never collected: `.staging-*` starts with a dot so the sweep glob at :43 never matches it, and the EXIT trap doesn't run on KILL. They accumulate in `~/.cache` unboundedly.
- `launcher.nix:29-31` — publish isn't fsynced and `.complete` is the only validity check: on ext4 (delayed allocation) a power loss right after first launch can leave a `.complete` cache full of truncated files, and nothing ever re-validates or heals it.
- `launcher.nix:24-26` — `ln -s` of the five fixed names succeeds dangling if a future deb drops/renames one of them, and the cache is still marked `.complete` (the equivalent build-time links in `package.nix` would fail the build instead).
- `package.nix:76` — the 5 trailing spaces in the replacement are load-bearing byte-padding (pattern and replacement are both 28 bytes; a length change would shift every payload after offset ~14.2M while the asar header offsets stay stale, with a green build). They look exactly like a typo to a future cleanup — maybe assert the asar size is unchanged after the sed, or at least say in the comment that the padding is intentional.
- `package.nix:155` — in 26.818.61809 `classic-level` lives at `plugins/{browser,chrome}/node_modules/classic-level/...`, one level above the `scripts/node_modules/...` path this rm targets, so that cleanup is now inert. Benign today (only the glibc prebuild ships there), but it will bite on a bump if upstream re-adds musl/android prebuilds.

Findings were surfaced with LLM assistance; each was verified by hand against the actual files before posting.
