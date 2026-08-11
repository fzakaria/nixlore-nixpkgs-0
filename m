From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-nettool: drop
Date: Tue, 11 Aug 2026 17:42:52 +0000
Message-ID: <551530.c5256749313@nixpkgs.nixlore.dev>
In-Reply-To: <551530@nixpkgs.nixlore.dev>
References: <551530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551530#issuecomment-5256749313
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I just took some time to read through the parts of the discussion that are relevant to the removal of packages that are unmaintained _upstream_. Since the discussion in the room has shifted to a different topic since then, here's my view on the situation, which I hope will move this PR and the whole "archived GNOME packages" situation forward:

Regardless of whether we do decide to drop the archived packages, I don't think the @NixOS/gnome team needs to keep taking on responsibility for them by staying the maintainer of these packages. If upstream GNOME doesn't support them, why should the GNOME team in nixpkgs have to maintain them? This would at least solve the problem of keeping the set of GNOME packages maintainable for us and staying ahead of things.

Still, I'm in favor of at least attempting to drop these archived packages: If a package is archived upstream, that's a pretty definitive indicator that this package will not receive any updates in the future, including security updates. That's an inherent risk, plus packages that are not maintained in nixpkgs (assuming we remove our maintainership) become a maintenance burden, e.g. for "treewides" that cannot be sufficiently automated, due to the time required to fix them if they break (especially for packages that have reverse dependencies), cognitive load, etc.

More generally, in my opinion, dropping should not be controversial on unstable. Users tracking unstable must expect breaking changes like package removals. If a user disagrees with our decision to remove a package, they are free to reinstate it (or maybe even we are happy to do so). Adding a package back is possible even on stable branches. Reverting is often as simple as hitting the "revert" button. In the worst case, users can maintain the derivation in their own config/tree. In the worst of worst cases, users can pin a nixpkgs revision.

Tbh I'm also not super convinced about having to wrap everything in `lib.warnOnInstantiate` first, as this further increases the burden on maintainers by making package removal a 2-step process, while we're already stretched thin and "picking up garbage" is already a thankless enough task.

So bottom line, to keep this productive:

1. I don't see a reason the GNOME team should keep maintaining these packages if they were archived upstream, so the least I'd do is remove our maintainership.
2. Imo we should attempt removing. If users want to use them anyway, they are free to add them back (or ask us nicely to add them back) or pursue any of the outlined alternatives.

Hope this helps!
