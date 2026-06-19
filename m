From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: move postgresql tests to passthru
Date: Fri, 19 Jun 2026 18:41:53 +0000
Message-ID: <531328.c4753972544@nixpkgs.nixlore.dev>
In-Reply-To: <531328@nixpkgs.nixlore.dev>
References: <531328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531328#issuecomment-4753972544
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies if I'm rehashing something we've already talked about, but doesn't it make sense to also run these tests in Hydra? I think this isn't happening because IIRC n-e-j stops recursing once it encounters a drv.
> 
> (EDIT: if we actually had this topic before, please just link it, I'm failing to find it right now, but I can re-read the discussion myself then :D )

I'm not sure whether we discussed this either. I'm sure I discussed in this a different context (haskell), but that probably doesn't apply here anyway.

It of course makes sense to make sure that hydra builds it, I just didn't think about it.

I guess the most straight-forward way of doing it would be to add `python3XXPackages.psycopg-tested`, so that this is tested with all python versions.

(Ideally there'd be a way to prevent that from being used in other packages, though. I probably could add it to `release-python.nix` directly, but then it would not be build by nixpkgs-review either.)

> I get why you want this, I'm just not a fan. Python is unfortunately quite brittle, which is why we run the tests in the first place.

@mweinelt would the above work for you? Or would you rather keep it as is?

I mean... personally, I wouldn't care that much, I'd be happy to just keep merging PostgreSQL updates straight to master :D. It's only once every few months anyway. Unfortunately, when rebuilds are > 1000 it *also* means I do so without the merge queue, because of that failing CI job, IIRC...
