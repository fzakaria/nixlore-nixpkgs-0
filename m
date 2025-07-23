From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Wed, 23 Jul 2025 15:58:15 +0000
Message-ID: <426629.c3109232541@nixpkgs.nixlore.dev>
In-Reply-To: <426629@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3109232541
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that this will not fully solve #397184, yet. That's because while in this PR we make the attrpath generation step fail when it hits asserts or throws, we do *not* do the same for main eval. That means a package could evaluate its `meta` section properly, not be filtered out, make it to eval - and then get ignored by `nix-env -qa`. The attrpath step uses `nix-instantiate --eval`, thus it fails.

A second step after this PR will have to look into using `nix-instantiate` for the eval step as well. That implies mapping over the returned derivations and turning them to outpaths in nix code, though - this is what nix-env does for us.
