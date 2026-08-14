From: "mornepousse" <mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failures: many packages src attribute is a 404
Date: Fri, 14 Aug 2026 11:56:22 +0000
Message-ID: <471645.c5293007331@nixpkgs.nixlore.dev>
In-Reply-To: <471645@nixpkgs.nixlore.dev>
References: <471645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471645#issuecomment-5293007331
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the 56 still-unchecked entries against master (8f07226, 2026-08-14).
About a third of them are no longer actionable.

**Source fetches again — these can be ticked off (12):**

`algol68g` · `attemptoClex` · `deskreen` · `grav` · `lato` · `mop` ·
`opencascade-occt` · `openra_2019` · `rsibreak` · `rtl-sdr-osmocom` ·
`simple64-netplay-server` · `sleek-todo`

**Removed from nixpkgs entirely, so the entry is moot (7):**

`cider` · `clipgrab` · `heptabase` · `ndjbdns` · `paper-gtk-theme` · `q2pro` ·
`tewi-font`

**Still 404 (31):** the rest of the unchecked list.

Method: evaluated `src.urls` for each attribute on current master, expanded the
`mirror://` schemes, and did a `HEAD` (falling back to a ranged `GET`). Worth
knowing where that is unreliable — I excluded six entries rather than guess:

- `paratype-pt-mono`, `paratype-pt-sans`, `paratype-pt-serif` resolve to a
  `.git` URL, which answers 200 regardless of whether the fetch works.
- `whisparr` and `xlockmore` reject `HEAD` and `GET` from curl (405/406), so
  no conclusion either way.
- `silverfort-client` has no plain URL in its `src`.

Note `opencascade-occt` is among the fixed ones — it was blocking the five
kicad attributes mentioned in the original list.
