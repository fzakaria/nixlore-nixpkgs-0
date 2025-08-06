From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: don't treat renames as rebuilds
Date: Wed, 06 Aug 2025 16:08:58 +0000
Message-ID: <431448.rc2257659548@nixpkgs.nixlore.dev>
In-Reply-To: <431448.rc2257633356@nixpkgs.nixlore.dev>
References: <431448@nixpkgs.nixlore.dev> <431448.rc2257633356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431448#discussion_r2257659548
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -73,11 +73,11 @@ let
> [...]
>    # Attrs
> -  # - keys: "added", "changed" and "removed"
> +  # - keys: "added", "changed", "removed" and "rebuilds"
>    # - values: lists of `packagePlatformPath`s
>    diffAttrs = builtins.fromJSON (builtins.readFile "${combinedDir}/combined-diff.json");
>  
> -  rebuilds = diffAttrs.added ++ diffAttrs.changed;
> +  rebuilds = diffAttrs.rebuilds;

check is cancelled because this is not a backport - no cherry-picks need to be checked.

You're looking for "lint / treefmt": https://github.com/NixOS/nixpkgs/actions/runs/16780296085/job/47516966762?pr=431448

This ran successfully. Same as `treefmt` locally.
