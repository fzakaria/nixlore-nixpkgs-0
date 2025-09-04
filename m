From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chickenPackages.chickenEggs: update
Date: Thu, 04 Sep 2025 17:37:56 +0000
Message-ID: <439007.c3254793705@nixpkgs.nixlore.dev>
In-Reply-To: <439007@nixpkgs.nixlore.dev>
References: <439007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439007#issuecomment-3254793705
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, but this means that `nix-env -f '<nixpkgs>' -qaP --xml` is broken now?

I don't think so. `-qa` should look at `meta.available`, which evaluates to false for this package without throwing an error.

I'm not sure whether the current eval could allow this to happen, I think it might since the change to catch asserts during attrpath generation, while we're not doing the same on outpaths generation, yet. But this doesn't seem like the case here.

I think this is a problem with `nixpkgs-review` here. It has this line:

https://github.com/Mic92/nixpkgs-review/blob/a78bda600c30452c7810a826479534d099f234d1/nixpkgs_review/buildenv.py#L36

Maybe that's related?

I'm not exactly sure what this is for, though.
