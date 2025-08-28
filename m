From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: allow local comparison with rebuilds
Date: Thu, 28 Aug 2025 15:39:49 +0000
Message-ID: <437934.rc2307820641@nixpkgs.nixlore.dev>
In-Reply-To: <437934.patch.ccc12c839b11@nixpkgs.nixlore.dev>
References: <437934@nixpkgs.nixlore.dev> <437934.patch.ccc12c839b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437934#discussion_r2307820641
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/README.md b/ci/eval/README.md
> @@ -2,25 +2,46 @@
> [...]
> +```
> +BASELINE=$(nix-build ci -A eval.all --no-out-link)
> +```
> +
> +Then, on the commit with your changes:
> +
> +```
> +nix-build ci -A eval.full --arg baseline $BASELINE

Bikeshedding: `full` doesn't spark too much joy either; the name that makes the most sense is actually `compare`, since that very naturally takes in a `baseline` parameter.
