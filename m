From: "DArtagan" <DArtagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustdesk: hash mismatch in source.drv on nixos-unstable
Date: Fri, 02 Oct 2026 17:00:43 +0000
Message-ID: <569440.c5957292323@nixpkgs.nixlore.dev>
In-Reply-To: <569440@nixpkgs.nixlore.dev>
References: <569440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569440#issuecomment-5957292323
X-GitHub-Login: DArtagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's that the tag moved (not the submodule). Upstream deleted the `1.5.0` tag and re-created it on a newer commit after nixpkgs-update had already hashed it. It looks like they do a `prerelease`, collect a bunch of fixes, then move the tag for the final release.  Both hashes are legitimate, and nothing looks tampered with. The fix is in #569507.

More details:
---

Timeline (UTC):

- 2026-09-25 08:35: `1.5.0` is tagged on rustdesk/rustdesk@e9ddbd8f460dac1b30b9815ba324a5dadc8d97b0. Pushing the tag triggers their [Flutter Tag Build](https://github.com/rustdesk/rustdesk/actions/runs/36113787859), which publishes the binaries as a GitHub prerelease ([`flutter-tag.yml`](https://github.com/rustdesk/rustdesk/blob/master/.github/workflows/flutter-tag.yml) → `flutter-build.yml`, `prerelease: true`).
- 2026-09-28 00:54: r-ryantm fetches that tag and gets `sha256-xuIUWxicsqCJoKRvIDy0YISCHK3qolf1nWS3XMAM3PM=` (#567710, merged 09-30 13:53).
- 2026-09-30 16:10:06: the `rustdesk` account deletes `refs/tags/1.5.0` (previously `e9ddbd8`) and re-pushes it on rustdesk/rustdesk@fada664df7a294d1d1a9ca3e7cd3637069122f17. CI [rebuilds](https://github.com/rustdesk/rustdesk/actions/runs/36742338021) and the release is published as final at 16:11:03. Current hash: `sha256-1xa7X+swBIb8Lz3c6m8SeNZAiJWNCUpw+UbdSsMkeSk=`.

What changed: [e9ddbd8...fada664](https://github.com/rustdesk/rustdesk/compare/e9ddbd8f460d...fada664df7a2) is a fast-forward of 18 ordinary merged PRs on `master`. They're mostly fixes: clipboard, DRM capture, Windows, and translations. No history was rewritten. `Cargo.lock` is identical in both commits, and the vendored deps build against the new source with the existing hash, so `cargoHash` does not need to change; only `src.hash` does.

This is a recurring pattern. RustDesk publishes a prerelease from the tag, then re-tags while fixes land:

| Version | Tag builds | Commits |
|---|---|---|
| 1.4.7 | 2 (06-02) | `50d5823` → `0c86d46` |
| 1.4.8 | 3 (06-20 to 06-21) | `cd2fff0` → `9ded8d6` → `3c574a4` |
| 1.5.0 | 2 (09-25, 09-30) | `e9ddbd8` → `fada664` |

For 1.4.7 and 1.4.8, nixpkgs-update happened to run after the final re-tag. This time it ran during the five-day prerelease window. It may be worth not auto-updating rustdesk while the GitHub release for a version is still marked as a prerelease. Otherwise this is likely to happen again.

(Investigation done with Claude Code (Claude Opus 5.5); I checked the findings before posting.)
