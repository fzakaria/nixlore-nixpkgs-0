From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [Backport release-26.05] gpac: add patches for CVE-2026-103227, CVE-2026-108538, CVE-2026-124030, CVE-2026-124031, CVE-2026-128239 and CVE-2026-128240
Date: Thu, 26 Nov 2026 13:17:32 +0000
Message-ID: <593623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593623
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #590836 to `release-26.05`, since the automatic backport failed.

The cherry-pick conflicted because `release-26.05` does not have #577803 ("gpac: use cacert bundle instead of vendored CA bundle"), so that commit is backported first.

`gpac-unstable` on `release-26.05` is at 26.07.0-unstable-2026-08-04, which predates all six fixes, so the two version bumps from master (#518151, #590225) are backported as well. 26.07.0-unstable-2026-11-18 contains all fixes.

With this, `pkgs/by-name/gp/gpac/package.nix` is identical to master.

Tested: `nix-build -A gpac -A gpac-unstable` on x86_64-linux (`release-26.05`), `MP4Box -version`.

This PR was prepared with AI assistance (Claude Code); I reviewed the changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593623
base-commit: 08fdbd6b94c2ac64e42a381f9757c29bdd8b1533
