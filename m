From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 15:21:19 +0000
Message-ID: <437934.rc2307768315@nixpkgs.nixlore.dev>
In-Reply-To: <437934.patch.ccc12c839b11@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev> <437934.patch.ccc12c839b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#discussion_r2307768315
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/README.md b/ci/eval/README.md
> @@ -2,25 +2,46 @@
> [...]
> -- `chunkSize`: The number of attributes that are evaluated simultaneously on a single core.
> +- `--arg chunkSize`: The number of attributes that are evaluated simultaneously on a single core.
>    Lowering this decreases memory usage at the cost of increased evaluation time.
>    If this is too high, there won't be enough chunks to process them in parallel, and will also increase evaluation time.
> -- `evalSystems`: The set of systems for which `nixpkgs` should be evaluated.
> +  The default is 5000.
> +  Example: `--arg chunkSize 10000`
> +- `--arg evalSystems`: The set of systems for which `nixpkgs` should be evaluated.

Also doc the `--arg quicktest true` parameter? It's quite nice. Only note is that it needs to be set on both baseline and followups.
