From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 19:27:19 +0000
Message-ID: <442035.rc2342131036@nixpkgs.nixlore.dev>
In-Reply-To: <442035.rc2341997166@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev> <442035.rc2341997166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#discussion_r2342131036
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

Yeah - to hit that, these fake derivations would need to be somehow exposed as attributes. I don't know how to get to them, though.
