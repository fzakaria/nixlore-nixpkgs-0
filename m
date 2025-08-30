From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Automatically notify/request review of maintainers for dependents affected by the addition of knownVulnerabilities
Date: Sat, 30 Aug 2025 16:03:23 +0000
Message-ID: <438368.c3239368120@nixpkgs.nixlore.dev>
In-Reply-To: <438368@nixpkgs.nixlore.dev>
References: <438368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438368#issuecomment-3239368120
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although this should technically be discoverable. I think it would show up as a package removal, because the insecure package would disappear from the Eval results.

Turns out that's wrong, because we continue to eval insecure packages. Thus we can't easily "see" these.

> But I do think that the standard “foo: drop” case should automatically ping the maintainer of that package

We *can* easily ping maintainers of actually removed packages, though - doing so in #438652.

> and I do think that some kind of notification at some point in the process makes sense for things like Qt 5 WebEngine.

I also had another idea a while ago: *Optional* review requests. This could be based on the [requested actions](https://docs.github.com/en/rest/guides/using-the-rest-api-to-interact-with-checks?apiVersion=2022-11-28#check-runs-and-requested-actions) feature. I have never used it, but I think this would allow to collect additional maintainers, not ping them at first, but enable some buttons in the PR's summary page to easily request more reviews/pings.
