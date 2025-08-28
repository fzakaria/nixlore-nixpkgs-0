From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 15:18:17 +0000
Message-ID: <437934.rc2307758647@nixpkgs.nixlore.dev>
In-Reply-To: <437934.patch.ccc12c839b11@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev> <437934.patch.ccc12c839b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#discussion_r2307758647
X-GitHub-Login: philiptaron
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

Mildly unrelated to this PR, but:

```suggestion
  nix-build ci -A eval.all
```

I think the jobs and cores thing is excess to requirements. There's 4 jobs to run, and specifying that doesn't change matters. The `--cores` thing is [duplicating the official `nix-build` documentation on the matter](https://nix.dev/manual/nix/2.30/command-ref/nix-build#opt-cores), and doesn't really articulate why you'd want to do it (because it's making your system grind to a halt, likely.)
