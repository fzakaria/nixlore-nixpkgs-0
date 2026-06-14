From: "LivResonata" <LivResonata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: compatibility tools missing fonts - displays missing character squares
Date: Sun, 14 Jun 2026 15:23:20 +0000
Message-ID: <527373.c4702179512@nixpkgs.nixlore.dev>
In-Reply-To: <527373@nixpkgs.nixlore.dev>
References: <527373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527373#issuecomment-4702179512
X-GitHub-Login: LivResonata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been checking for duplicate issues and I found this. The difference from mine is that I have the issue with mpv where the on-screen display just breaks with the following error:

```
[osd/libass] Error opening font: '/home/livresonata/.local/share/fonts/fonts/NotoSans[wdth,wght].ttf', 0
```

When trying to force it to use a different font with `--osd-font="Adwaita Sans"` (from `pkgs.adwaita-fonts`), issue's fixed.

Attempting to test for  `--osd-font="Noto Sans"` and `--osd-font="Noto Serif"` will produce the same error with the respective `NotoSans[wdth,wght].ttf` and `NotoSerif[wdth,wght].ttf` not being found.

Related PRs that have handled the issue are:
- #230938
- #310661
