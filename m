From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Automatically notify/request review of maintainers for dependents affected by the addition of knownVulnerabilities
Date: Fri, 29 Aug 2025 23:03:44 +0000
Message-ID: <438368.c3238610607@nixpkgs.nixlore.dev>
In-Reply-To: <438368@nixpkgs.nixlore.dev>
References: <438368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438368#issuecomment-3238610607
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether we should just ping maintainers of _removed_ packages in general - no matter whether the files for these packages were changed or not.

Yes, this seems like a good idea. There’s no reason that opening a simple “foo: drop” PR shouldn’t automatically ping the relevant maintainers.

The only case i can imagine being an issue is when the package is high up a dependency tree, especially when the marking is somehow conditional. For instance, the average package maintainer probably doesn’t care about some issue in a library two levels up causing it to be broken only on one platform in a way that’s expected to be fixed? It’s at least not obviously actionable for them.

For `knownVulnerabilities`, the WebEngine PR was opened before we trimmed down many of the dependencies, so there could have been some notification spam, although that could have been avoided by marking as a draft and there’s always the requested reviewer limit (though in a sense that’s a drawback: we could whittle it down to five maintainers that should *actually* be pinged and then they don’t get pinged because we already hit the limit).

Maybe a heuristic: if there’s fewer than *n* packages being dropped, add the maintainers to the ping list, otherwise don’t bother?
