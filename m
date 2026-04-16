From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim 2026 roadmap
Date: Thu, 16 Apr 2026 15:10:33 +0000
Message-ID: <498672.c4261169432@nixpkgs.nixlore.dev>
In-Reply-To: <498672@nixpkgs.nixlore.dev>
References: <498672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498672#issuecomment-4261169432
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recurrent issue in support and quite confusing to user is how neovim gets wrapped by default, ignoring user config all of a sudden eg.: 
https://github.com/NixOS/nixpkgs/issues/177375 . 
I also regret that nixpkgs uses X / X-unwrapped instead of X / X-wrapped.

I think we could try (over 2 releases probably, I havent a defined technical plan to handle the migration yet) to rename `neovim-unwrapped` into `neovim` and people wanting nixpkgs to preconfigure neovim would need to opt-in with `preconfigureNeovim { plugins = [];}` (or whatever name, `wrapNeovim` being already taken). This would remove the suprise factor.
