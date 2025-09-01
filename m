From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/eval/compare: ping maintainers of removed packages
Date: Mon, 01 Sep 2025 12:16:40 +0000
Message-ID: <438652.rc2313793804@nixpkgs.nixlore.dev>
In-Reply-To: <438652.patch.4126ef7e00fe@nixpkgs.nixlore.dev>
References: <438652@nixpkgs.nixlore.dev> <438652.patch.4126ef7e00fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438652#discussion_r2313793804
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -21,43 +22,18 @@ let
> [...]
> -        if (builtins.tryEval value).success then
> -          if value != null then true else builtins.trace "${pkg.name} exists but is null" false
> -        else
> -          builtins.trace "Failed to access ${pkg.name} even though it exists" false
> -      )
> -    else
> -      builtins.trace "Failed to locate ${pkg.name}." false
> -  ) enrichedAttrs;

This part did not only filter out packages that failed to evaluate, but also `null` values. Need to add that part back.
