From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 18:31:05 +0000
Message-ID: <442035.rc2342015708@nixpkgs.nixlore.dev>
In-Reply-To: <442035.rc2341997166@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev> <442035.rc2341997166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#discussion_r2342015708
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -13,7 +13,12 @@
>    byName ? false,
>  }:
>  let
> -  combined = builtins.storePath combinedDir;
> +  # Usually we expect a derivation, but when evaluating in multiple separate steps, we pass

I'm having a hard time to come up with a case where the fake derivation would be a problem. Would we need to.. somehow *expose* this derivation and then try to do something with `nix-env` on it or so? Like explicitly querying its `drvPath`?

This seems so unlikely to me that I wouldn't bother the complication.
