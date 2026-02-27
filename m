From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Fri, 27 Feb 2026 12:42:14 +0000
Message-ID: <489526.c3972762720@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-3972762720
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing I'd note is I expect the builds take a significant amount of time & with the proliferation of librusty_v8 copies now I really don't want there to be more than like 3 versions at a time.
We may still want a fetcher for prebuilt statics.

My plan was to eventually expand this build setup to provide multiple versions of librusty_v8 in a central place, with versions needed by dependents. This also depends on whether other users of librusty_v8 want to migrate to this approach. I chose deno as first package, as I use it and is probably the most impactful user.

I had a cursory look in nixpkgs and there seem to be six packages using librusty_v8:
- spacetimedb (v145.0.0)
- deno (v145.0.0)
- brioche (v140.2.0)
- windmill (v130.0.7)
- vl-convert-python (v0.105.1)
- router (v0.74.3)

I think we are well suited to build versions of librusty_v8 for deno and spacetimedb, and maybe brioche and windmill. The last two have too old librusty_v8 versions for my taste.
@akotro what is your take on this as maintainer of spacetimedb?
