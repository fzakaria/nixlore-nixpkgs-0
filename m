From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: pass outpaths via cachix instead of artifacts
Date: Thu, 21 Aug 2025 19:44:39 +0000
Message-ID: <435535.rc2291976319@nixpkgs.nixlore.dev>
In-Reply-To: <435535.rc2291704198@nixpkgs.nixlore.dev>
References: <435535@nixpkgs.nixlore.dev> <435535.rc2291704198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435535#discussion_r2291976319
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -5,8 +5,6 @@ description: 'Checkout into trusted / untrusted / pinned folders consistently.'
>  inputs:
>    merged-as-untrusted-at:
>      description: "Whether and which SHA to checkout for the merge commit in the ./untrusted folder."
> -  pinned-from:
> -    description: "Whether to checkout the pinned nixpkgs for CI and from where (trusted, untrusted)."

I think in the only cases where we would benefit from *not* checking out the pinned nixpkgs, we already don't use our custom action to begin with, because we only need a spare checkout anyway. For example `check.yml` -> `commits` job.

Ah, we could theoretically benefit from it in "Eval / misc", but.. it would - if at all - only make a difference of about 1 sec or so. So not really worth it.
