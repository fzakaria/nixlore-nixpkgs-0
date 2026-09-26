From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial Categories implementation
Date: Sat, 26 Sep 2026 12:02:03 +0000
Message-ID: <559645.c5846094638@nixpkgs.nixlore.dev>
In-Reply-To: <559645@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645#issuecomment-5846094638
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not to disparage any work done here, but I guess I just reject the premise that this is necessary. I especially don't think it's useful or beneficial.

OK, let's see if I can convince you otherwise :grin:. First, my personal use cases:

- Discover packages I don't know exists in nixpkgs. I'm often looking for a specific type of package, and having categories can be the difference between a very tedious, multi-hour search using various heuristics to find relevant packages, and immediately reducing the search space by several orders of magnitude.
- Exclude irrelevant results from searches. Sometimes when using search.nixos.org I get a bunch of results which are not relevant, because the search term I'm using is generic or matches a bunch of packages with similar names. Categories would be one easy way to exclude such results. For example, if there are a bunch of Python packages with a specific term, and I know the thing I'm looking for is not a Python package, I could exclude the "implemented in Python" category from the search.

> Instead, I think what's likely to happen if this is adopted is large amounts of bike shedding about:
> 
> 1. Should this new meta item be mandatory for every new package?

Not yet. Maybe once this feature stabilises, but it's up to the community to decide whether this is important enough. Last I checked, a bunch of packages don't even specify their own license, so I suspect this will not happen any time soon.

> 2. Should we backfill existing packages?

This would be up to anyone who wants to do it. We already have a large group of people interested in package categories, and I would expect many of them to be interested in adding categories to existing packages. The feedback from several people at NixCon seems to confirm this, and people have already suggested several heuristics we could use to mass categorise with low effort.

> 3. How do we handle contradictions?

Same way we handle any other broken metadata: ask the person who introduced the contradiction, the package maintainer, or ideally fix it yourself, as long as you're certain it's an actual contradiction.

> 4. What happens if a maintainer has an opinion about one of the above, but a reviewer disagrees?

Same way as any other review disagreement. I've never seen huge disagreements about what the package description should be, so I don't expect categories to be different.

> 5. Do we create a new category for every special package?

No. Creating new categories would be a judgement call for the package maintainer, PR author, and reviewers to work out.

> 6. Arguments about package B belonging in categories X, Y, Z, but then another use saying they belong in F, x, Z, but not Y.

No ontology is ever going to be perfect, we're going to have to use human judgement. I would expect the bias be towards more categories rather than fewer, since the presence of a tag adds more information than the absence of a tag, as long as the package doesn't have more than 50% of all possible tags.

> I just don't view any of these as productive use of contributor or maintainer time.

For the reasons above, I don't envision that categories will add much overhead to anyone who isn't interested in adding or maintaining category metadata.

> Additionally, when new users observe these categories and are confused as to why not every package has the correct metadata, we have to explain the above.

Like every other metadata field, this should only require linking to https://nixos.org/manual/nixpkgs/stable/#chap-meta. (I still need to add this!)

> Things like this, I guess. If you can convince me of the points above, then maybe I can 👍

HTH
