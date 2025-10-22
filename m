From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare/maintainers: fix maintainer pings without meta.position
Date: Wed, 22 Oct 2025 20:15:20 +0000
Message-ID: <454648.rc2453246720@nixpkgs.nixlore.dev>
In-Reply-To: <454648.rc2453128260@nixpkgs.nixlore.dev>
References: <454648@nixpkgs.nixlore.dev> <454648.rc2453128260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454648#discussion_r2453246720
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

> I can make the suggested change tomorrow-ish, unless someone beats me to it! ;)

https://github.com/NixOS/nixpkgs/pull/454665 -- help testing would be great; the only semantic difference is that it will error if `meta.position` is ever `null` 🙂
