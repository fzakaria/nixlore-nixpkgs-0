From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: cannot use new nix CLI without flakes
Date: Thu, 14 Aug 2025 07:08:15 +0000
Message-ID: <433516.c3187217587@nixpkgs.nixlore.dev>
In-Reply-To: <433516@nixpkgs.nixlore.dev>
References: <433516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433516#issuecomment-3187217587
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your "steps to reproduce" shows `nixos-rebuild --flake --file`, which should give an error because they're mutually exclusive. In the absence of flakes, `nix-build` and `nix build` will do the same thing. Why is it important which one `nixos-rebuild-ng` uses internally?

Oh ok, thanks, that makes more sense. I was also confused by what was the actual objective here and assumed that what was requested is that `--flake --file` to be supported.

> They have different UI.
It doesn't really matter, but I don't see why it shouldn't be an option

This is not a strong argument to migrate to the new CLI. It is very likely that someone out there depends on the output format of the old CLI (believe in me that people depend on some really weird behaviors of `nixos-rebuild`), and keeping 2 separate code paths because "the UI is different" doesn't seem to be a good motivation.
