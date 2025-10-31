From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: Can't copy on wayland (GNOME)
Date: Fri, 31 Oct 2025 11:25:15 +0000
Message-ID: <439041.c3472619740@nixpkgs.nixlore.dev>
In-Reply-To: <439041@nixpkgs.nixlore.dev>
References: <439041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439041#issuecomment-3472619740
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Enough people are on Wayland and I don't think it'll add too much bloat for people who aren't. With the flag, Xorg users can disable it if they really want to.

Unsure if I should open a new issue for this, but it's unclear to me how to override this when using the `programs.neovim` module, as it doesn't expose this wrapper arg (unlike eg. `configure`) and `programs.neovim.finalPackage` is read-only. `wl-clipboard` doesn't work on my system—it hangs specifically when invoked by neovim, for a reason that is unclear to me, although I think it's related to GNOME's anti-focus-stealing mechanics. I was using `xclip` instead, which works okay, but `wl-clipboard` has a higher priority in neovim and thus this change is a regression for me personally 😅

I would rather not configure nvim to use `xclip` specifically, as I use the same config on different platforms, and it was working well before.
