From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] salut: fix build with newer rustc
Date: Sun, 08 Nov 2026 09:30:13 +0000
Message-ID: <584661.c6719831187@nixpkgs.nixlore.dev>
In-Reply-To: <584661@nixpkgs.nixlore.dev>
References: <584661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584661#issuecomment-6719831187
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say we should drop this one. Packages only in AUR besides nixpkgs https://repology.org/project/salut/versions, very small popularity, 4 years without updates and many better alternatives exists (dunst, mako, swaync)

@qweered my initial reasoning for keeping the package was the following:
- strangely, the init in nixpkgs was Nov 5, 2023, which was a year **after** it was already inactive, last commit was Dec 17, 2022
- there was a recently merged maintainance PR for it https://github.com/NixOS/nixpkgs/pull/543822
- the package is for wayland, and wayland is still a pretty new protocol compared to X11

so i figured there may be still users for this package
but if there are better alternatives as you said, i also think we should drop this package. I'll change this PR to drop the package.
btw, how did you find out that there are alternatives for this package? Is there some useful site i can automatically check or did you do manual research?

I think the problem is also that there are no offficial criteria on when to drop a package.
For my future PRs, i will use the following criteria:
```markdown
DROP a package, if all of the below are true:
- package is failing in hydra
- last upstream commit older than 3 years
- orphan, no maintainers, no other packages use it
```
