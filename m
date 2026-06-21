From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Sun, 21 Jun 2026 03:26:59 +0000
Message-ID: <517881.rc3447850438@nixpkgs.nixlore.dev>
In-Reply-To: <517881.rc3391042804@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.rc3391042804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3447850438
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1101,8 +1076,31 @@ let
> [...]
> +
> +            ${
> +              if opt.options ? type && (res ? type || opt.options.type ? functor.wrappedDeprecationMessage) then
> +                "type"
> +              else
> +                null
> +            } =
> +              (

Done. Dropped the inline of `typeSet` since it's technically a change in behavior if `mergedType == null`.
