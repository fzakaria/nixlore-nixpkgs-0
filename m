From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare/maintainers: fix maintainer pings without meta.position
Date: Thu, 23 Oct 2025 07:48:59 +0000
Message-ID: <454648.rc2454234811@nixpkgs.nixlore.dev>
In-Reply-To: <454648.rc2453128260@nixpkgs.nixlore.dev>
References: <454648@nixpkgs.nixlore.dev> <454648.rc2453128260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454648#discussion_r2454234811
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

This should not happen, because the code that sets it is:

```
      ${if pos == null then null else "position"} = pos.file + ":" + toString pos.line;
```

So it can never be null.
