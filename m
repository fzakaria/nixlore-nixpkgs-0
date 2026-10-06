From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: fix running with syntax-highlighting
Date: Tue, 06 Oct 2026 02:10:46 +0000
Message-ID: <569134.c6007906850@nixpkgs.nixlore.dev>
In-Reply-To: <569134@nixpkgs.nixlore.dev>
References: <569134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569134#issuecomment-6007906850
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux, built from 5b554f7: `quarto 1.10.18` with `pandoc 3.7.0.2`.

- The three-line `.qmd` from #519484 renders. The same file still fails on current nixos-unstable (494ce7fd23ff) with `Aeson exception: Error in $: Unknown option "syntax-highlighting"`.
- Two real Quarto websites render whole: a course-site template (10 pages) and a course site built from it (28 pages). The course site's code blocks come out highlighted and line-numbered, its Makefile listings keep their tabs (`preserve-tabs`), and quarto prints no warnings.
- Both also build their PDF once `lualatex-math`, `luacolor` and `lua-ul` are added to the `texliveSmall.withPackages` they use, since quarto 1.10 runs lualatex for it. That is about our TeX set rather than this PR; I mention it for anyone moving off an older quarto.

We have kept these sites on nixos-25.05 (quarto 1.7.30 with pandoc 3.6) because of #519484, so thank you for this.
