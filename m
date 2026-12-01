From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.11] tpnote: 1.27.5 -> 1.27.6
Date: Tue, 01 Dec 2026 23:08:55 +0000
Message-ID: <596325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596325
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #592335 to `release-26.11`.

The 1.27.6 bump landed on `master` on 2026-11-24, three days after the
1.27.5 bump (#591365), and so just missed the 26.11 branch-off. 26.11
therefore ships 1.27.5, which carries two user-visible bugs that
1.27.6 fixes:

- **The viewer refuses its own tab.** HTTP cookies have no port
  dimension (RFC 6265), so the bare `tpnote` session cookie was shared
  by every viewer instance the browser talked to on `localhost`.
  Opening a second note while a first one's viewer tab was still open
  made the two instances overwrite each other's token in the cookie
  jar, and whichever lost the last write then refused its own,
  legitimate tab with "Access to this note was refused". The cookie is
  now named `tpnote-<port>`.
- **A panic while rendering HTML.** Via `parse-hyperlinks` 0.29.6, a
  char-boundary panic in `html_inert()`.

1.27.6 is a patch release: bugfixes, tests and documentation only, no
API change and no new features.

The `package.nix` on `release-26.11` and on `master` are byte-identical
apart from `version`, `hash` and `cargoHash`, so this is a clean
cherry-pick of the `master` commit.

### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] `nix-build -A tpnote` on this branch succeeds. It resolves to
  `/nix/store/4q4fynrgn2c2cacw158v5vhvz4c4ypf7-tpnote-1.27.6`, which
  substitutes from `cache.nixos.org`: the 26.11 eval produces exactly
  the derivation Hydra already built for unstable, confirming both
  hashes and meaning no rebuild cost for the channel.
- [x] The resulting binary reports `version: 1.27.6`.
- [x] Tests run during the build (`tpnote-lib` test suite, as on `master`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596325
base-commit: 83441fde4b0eaf1cc1e0c3120dd218f0e474319a
