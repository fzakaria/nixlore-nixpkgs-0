From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 14:04:31 +0000
Message-ID: <550073.c5370855276@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#issuecomment-5370855276
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @ju1m for your detailed response. In hindsight I realize my comment was more confrontational than I prefer, so I apologize if I came off too harsh.

I've followed bonfire for a while and agree it would be cool to have nix packaging support for it.


> But I do concede that caching at the package level (ie. mixNixDeps)
has much less importance in Elixir than in other languages like Nixpkgs' haskellPackages
because any change in config/ will rebuild all Elixir deps

It actually doesn't always have to be this way, and one of my personal goals is to shine light on this. See https://github.com/code-supply/deps_nix/pull/50 for how deps_nix can be used to change this default. Yes, some deps (including rustler ones) rely on compile-time config, but much of the elixir ecosystem does not. In my personal projects I've been switching to defaulting no-app-config and only selectively enabling those that need it through overrides. I'd like these to be the exceptions, not the standard, and nixpkgs+deps_nix tooling should support this. I'm open to ideas for how we can improve this further. For example, one idea that just came to mind, can we create a simple `config/` shim for rustler-only deps that could limit the scope of changing inputs?

> I opened an issue 8 months ago:
> https://github.com/code-supply/deps_nix/issues/42

Thanks, I hadn't seen this. I've admittedly not looked too deeply into the rustler workarounds in deps_nix. Perhaps I should.

> I guess updating the package more regularly (Bonfire has new release candidates almost every week)

I'd actually strongly recommend this, and do so leveraging the updateScript. This will prove the script works as needed, and will allow you to feel more confident in the longer term. A release could bring other breaking changes, but at least you can be confident in the core of the updating scripts.

> I don't mind re-targeting that PR to Bonfire's upstream,

Personally, I'd be worried that much of my concerns would apply upstream as well. I've seen too many projects where a nix user contributed nix bits, only for them to languish and become broken. Doubly so with the complexity of this packaging.

I don't mean to run you away from nixpkgs, or discourage you from continuing here. I'd feel a **lot** better if there was at least one committed user of this work. Without that, and with a limited timespan of paid maintenance, I'm worried this will end up like so many other packages in nixpkgs that don't have active users/maintainers. That said, I am but one committer amongst many and others can disagree and proceed with or without my support.

Thanks again for hearing me out and thinking through these concerns.
