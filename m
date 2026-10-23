From: "intiluha" <intiluha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pass: mark clips sensitive for clipboard managers
Date: Fri, 23 Oct 2026 07:19:13 +0000
Message-ID: <577693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577693
X-GitHub-Login: intiluha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

`pass -c` hands the password to `wl-copy`, which offers it as plain text, so every
clipboard manager (cliphist, clipman, ...) records it in its history. wl-clipboard 2.3.0
(2026-03-22, in nixpkgs) added `wl-copy --sensitive`, which also offers the
`x-kde-passwordManagerHint` type that KeePassXC and others set; cliphist and friends skip
such clips.

Upstream has a one-line patch for it on its list since 2026-03-24, with a feature check
through `wl-copy --help` so older wl-clipboards keep working:
https://lists.zx2c4.com/pipermail/password-store/2026-March/004971.html

password-store hasn't had a release since 1.7.4 (2021) or a commit to `password-store.sh`
since 2022, so this carries the patch until it lands.

## Things done

- Built `pass` with `waylandSupport = true` on master; its test suite (installCheck) passes.
- Verified the installed `.pass-wrapped` has the new line in `clip()`.
- Running the same change on three NixOS hosts since 2026-10; `pass -c` no longer shows up
  in cliphist's history.

- [x] Built on platform: x86_64-linux
- [x] Tested, as applicable: the package's own tests
- [x] Fits CONTRIBUTING.md.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577693
base-commit: b985a1440536a2685edf8f777f97b018584d0f32
