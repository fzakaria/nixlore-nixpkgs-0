From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Mon, 08 Sep 2025 19:47:47 +0000
Message-ID: <441204.c3267711041@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3267711041
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if you continue running the process so that those get moved to `excluded.yaml` too, until there are no such packages? i.e., simulating what would happen if you made the script look at reverse dependencies. How much more gets dropped?

This would not change anything. The packages you are thinking about were already considered in `transitive-broken.yaml` - and my script goes through these as well.

My comment about "this does not consider reverse dependencies" is specifically targeted at what @maralorn and I talked about when we discussed this initially - sorry I should have made that more clear. The original idea was to essentially only drop leaf packages (and then do *this* recursively until fix point), so that everything that is still needed by another package will stay. But as I outlined above, this *is* kind of pointless, because this will just keep dependencies for packages that are broken anyway.
