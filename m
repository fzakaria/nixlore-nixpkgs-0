From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: pass outpaths via cachix instead of artifacts
Date: Thu, 21 Aug 2025 17:21:10 +0000
Message-ID: <435535.rc2291704198@nixpkgs.nixlore.dev>
In-Reply-To: <435535.patch.c18d1e4af8eb@nixpkgs.nixlore.dev>
References: <435535@nixpkgs.nixlore.dev> <435535.patch.c18d1e4af8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435535#discussion_r2291704198
X-GitHub-Login: MattSturgeon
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

I'm glad to see this complexity disappear. So we now always checkout both pinned-trusted and pinned-untrusted?

Are there any workflows(jobs) that'd benefit from a simple `checkout-pinned` boolean input, though? If so, that'd form a nice middle ground between simplicity and optimization.
