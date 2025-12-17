From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf: add --preserve-origin feature, add test
Date: Wed, 17 Dec 2025 21:49:02 +0000
Message-ID: <471666.c3667342188@nixpkgs.nixlore.dev>
In-Reply-To: <471666@nixpkgs.nixlore.dev>
References: <471666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471666#issuecomment-3667342188
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you also notice `appendRunpaths = [ "$ORIGIN" ]` used someplaces in the tree? Which approach do you find more preferable?

I did not spot this (one) occurrence, which seems to be here: https://github.com/NixOS/nixpkgs/blob/0481004277c84bf6ff0fd99c09ab5dbf650fc451/pkgs/development/cuda-modules/buildRedist/default.nix#L304

I think it would be preferrable if this would start using `--preserve-origin`, as `appendRunpaths = [ "$ORIGIN" ]` adds another `RUNPATH` unconditionally everywhere (as a hack to prevent it getting removed where needed), whereas `--preserve-origin` only keeps it where it already was. 

Whether it actually makes a difference in practice of course depends on whether the ELF files all come with `$ORIGIN` in `RUNPATH` or not, I didn't look at them.
