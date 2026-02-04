From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-options-doc: builtins.toFile creates options.json without proper store path context
Date: Wed, 04 Feb 2026 20:54:54 +0000
Message-ID: <485682.c3849697331@nixpkgs.nixlore.dev>
In-Reply-To: <485682@nixpkgs.nixlore.dev>
References: <485682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485682#issuecomment-3849697331
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im not sure why we would want to revert it, as that simply adds an unnecessary builtins.toFile in the middle of it.

But it is up to you I suppose, it doesn't really matter to me if the change is left there or not. I personally still think it is a reasonable change even though it does not solve the issue.

I thought that it would be an effective fix, as the original filer of the issue said that `pkgs.writeText` would fix it, and so I realized that if `pkgs.writeText` would fix it, so should this, as that is what `pkgs.writeText` does, and that this was cleaner regardless.

It turns out `pkgs.writeText` does not fix it either. I simply got fooled by caching.

But it is still somewhat cleaner of a solution than what was there before and works fine.

Again, it really doesn't matter to me if you revert it or not, if you feel that is better just so that we don't change stuff, that is fine with me. But if we leave it, it is still a fine change.


> If we want to solve it (we don't have to, it doesn't affect upstream nix), the correct solution is probably to scrub store paths from the JSON string; e.g. using a similar strategy to [remove-references-to](https://nixos.org/manual/nixpkgs/unstable/#fun-remove-references-to).

That sounds expensive, it is a long file, but maybe not? We already render the json like twice anyway. We could add such a scrub right there in the derivation and otherwise leave it as it is now
