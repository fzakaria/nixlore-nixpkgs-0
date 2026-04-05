From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider replacing ofborg with builds in GitHub Actions?
Date: Sun, 05 Apr 2026 01:02:26 +0000
Message-ID: <506749.c4188031464@nixpkgs.nixlore.dev>
In-Reply-To: <506749@nixpkgs.nixlore.dev>
References: <506749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506749#issuecomment-4188031464
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this discussion is necessarily about replacing ofborg with nixpkgs-review.

I do pretty literally mean that, at least to a first approximation! cf. “To save on reimplementation work and enjoy its other advantages, we could use `nixpkgs-review` for this.” onwards.

80% of what ofborg does in practice is infer changed packages from commit messages and try to build them. `nixpkgs-review` will more reliably find changed packages and build them. It will also build some extra stuff (reverse dependencies), but that’s generally a good thing and (along with the Darwin capacity issues) is the reason that we have lots of people running their own `nixpkgs-review` commands. They often use GitHub Actions compute for this, and the Enterprise limits make it possible for us to do that at scale as part of our CI rather than having people do it manually.

The issues to solve are mostly around large rebuilds, but as I said I think that there are good‐enough simple solutions that can be done without any changes, and if functionality that multiple people have wanted for a while now was implemented we could do even better. But it’s precisely that `nixpkgs-review` is so popular, and would (seemingly) be so easy to integrate into our existing CI, that make it seem like a good choice to me – it would be a mutually‐beneficial arrangement and keep the complexity of our CI code manageable.

> I don't have a strong opinion on this, but I want to point out one difference between ofborg and nixpkgs-review: nixpkgs-review currently [does not](https://github.com/Mic92/nixpkgs-review/issues/178) run NixOS tests.

I believe that ofborg builds NixOS tests when they’re present in `passthru.tests` or when requested to by a comment. I’m not sure if it builds them just when adding a new test, as requested in the linked `nixpkgs-review` issue? But yes, https://github.com/Mic92/nixpkgs-review/issues/77 and https://github.com/Mic92/nixpkgs-review/pull/397 would be a real gap compared to existing ofborg functionality here. I think `--additional-package` is sufficient to provide `@ofborg build`/`@ofborg test` functionality, though, and of course the benefit of adding support for `passthru.tests` to `nixpkgs-review` would go beyond just Nixpkgs CI. (What you ideally want to match ofborg semantics is “build `passthru.tests` for things at the first depth”, but that’s more complex. Note that r-ryantm does build `passthru.tests` itself already, at least.)
