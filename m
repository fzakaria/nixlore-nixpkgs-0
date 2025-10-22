From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare/maintainers: fix maintainer pings without meta.position
Date: Wed, 22 Oct 2025 19:53:42 +0000
Message-ID: <454648.rc2453196274@nixpkgs.nixlore.dev>
In-Reply-To: <454648.rc2453128260@nixpkgs.nixlore.dev>
References: <454648@nixpkgs.nixlore.dev> <454648.rc2453128260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454648#discussion_r2453196274
X-GitHub-Login: MattSturgeon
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

FYI it may be more correct to do:
```suggestion
        ++ lib.optionals (drv ? meta.position) [
```
if it's not supposed to be nullable.
