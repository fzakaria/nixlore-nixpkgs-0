From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: inherit license in wrapper
Date: Fri, 11 Sep 2026 06:14:11 +0000
Message-ID: <562151.c5630297593@nixpkgs.nixlore.dev>
In-Reply-To: <562151@nixpkgs.nixlore.dev>
References: <562151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562151#issuecomment-5630297593
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it's not entirely clear to me what the license of a derivation in general describes. In most cases there is a naive solution, but not for wrappers / `buildEnv` results, I think.

If the license describes the contents of the `/nix/store/...` paths, then this derivation should have Nixpkgs' license, i.e. MIT.

But if instead the licenses of its constituents propagate outwards, then just inheriting the postgres license will not be enough - all of the extensions' licenses would need to be added in an AND pattern as well!

The context is "every derivation should have a license", which unfortunately does not help to answer this question.

Also, as an aside - *if* inheriting straight from `postgresql` was the right thing - why only inherit the license and not other `meta`?
