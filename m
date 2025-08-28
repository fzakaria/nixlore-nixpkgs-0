From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 15:47:50 +0000
Message-ID: <437934.rc2307840566@nixpkgs.nixlore.dev>
In-Reply-To: <437934.rc2307758647@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev> <437934.rc2307758647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#discussion_r2307840566
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/README.md b/ci/eval/README.md
> @@ -2,25 +2,46 @@
> [...]
> +  nix-build ci -A eval.singleSystem
> +  ```
> +
> +- Run eval for all supported systems:
> +  ```
> +  nix-build ci -A eval.all \
> +    --max-jobs 4 \
> +    --cores 2

I do agree with that change, yes. I always run `nix-build ci -A eval.all` plain, which means I get maxxed out at the 4 jobs and 32 cores. 21 chunks in parallel is quite fast.

But I have no idea how that works on machines with less memory..
