From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare/maintainers: fix maintainer pings without meta.position
Date: Wed, 22 Oct 2025 20:01:33 +0000
Message-ID: <454648.rc2453213999@nixpkgs.nixlore.dev>
In-Reply-To: <454648.rc2453128260@nixpkgs.nixlore.dev>
References: <454648@nixpkgs.nixlore.dev> <454648.rc2453128260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454648#discussion_r2453213999
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -72,7 +72,8 @@ let
>            (lib.unsafeGetAttrPos "src" drv)
>            (lib.unsafeGetAttrPos "pname" drv)
>            (lib.unsafeGetAttrPos "version" drv)
> -
> +        ]
> +        ++ lib.optionals (drv.meta.position or null != null) [

I tested this PR in action in https://github.com/NixOS/nixpkgs/actions/runs/18728070301/job/53418299210?pr=454434 - the job log for reviewer pings now shows the correct pings, so this fix works.

I can make the suggested change tomorrow-ish, unless someone beats me to it! ;)
