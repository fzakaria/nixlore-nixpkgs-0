From: "joonhoekim" <joonhoekim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ONLYOFFICE DesktopEditors: updates
Date: Thu, 27 Aug 2026 05:03:03 +0000
Message-ID: <526315.c5434605183@nixpkgs.nixlore.dev>
In-Reply-To: <526315@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315#issuecomment-5434605183
X-GitHub-Login: joonhoekim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS unstable (x86_64-linux), built from `b277334`. It works.

**Independent confirmation of the bug.** I ran into this from the other end before finding this PR. On 9.1.0, OnlyOffice's font scan log (`~/.local/share/onlyoffice/desktopeditors/data/fonts/fonts.log`) listed exactly 22 files, all from the package's own `share/desktopeditors/fonts` — not a single system font, and CJK rendered as boxes. So ONLYOFFICE/DocumentServer#1859 still reproduces on the version currently in nixpkgs, four years after it was confirmed upstream.

**With this PR:** 79 entries, 57 of them under `/usr/share/fonts`, using

```nix
onlyoffice-desktopeditors.override {
  extraFontPackages = with pkgs; [
    noto-fonts-cjk-sans noto-fonts-cjk-serif nanum pretendard liberation_ttf
  ];
}
```

Korean families (NanumGothic/NanumMyeongjo, Noto Sans/Serif CJK KR, Pretendard) register with their localized names, and the □ problem is gone.

I also checked two things that looked like they might bite, and don't:

- `symlinkJoin` with a single path — the default, with no `extraFontPackages` — still recurses down to file level, so `find -type l` finds the two Noto CJK `.ttc`s. Dropping `noto-fonts-cjk-sans` from `targetPkgs` doesn't regress a plain install.
- No font loss from filename collisions across packages. `--update=none` silently keeps the first one, which is fine here.

**One piece of feedback on the module.** `programs.onlyoffice` passes `config.fonts.packages` through unconditionally, with no way to narrow it. On this machine that is 30 packages, and the resulting `onlyoffice-fonts-dir` measures:

- 758 files, **1.9 GB**
- **378 font families** in the picker
- 250 of the 758 files are Nerd Fonts or icon fonts (`nerd-fonts.*`, `material-symbols`, `font-awesome`)

The disk cost is mostly reclaimed by `nix store optimise`, as the PR body says. The font picker is the part that doesn't recover — `sarasa-gothic` alone contributes 800 MB of terminal-oriented `.ttc` collections, and icon fonts have no business in a document font dropdown at all.

A `programs.onlyoffice.fontPackages` option defaulting to `config.fonts.packages` would let people narrow it without changing the default for anyone else. For comparison, the curated five-package set above comes to 57 files / 249 MB, and that is genuinely everything a document editor needs here.

Either way — this fixes a real, long-standing problem and I would like to see it land.
