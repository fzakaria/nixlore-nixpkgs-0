From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.makeOverridable: observe `<result>.__overriders`
Date: Thu, 02 Apr 2026 16:41:40 +0000
Message-ID: <454997.rc3029142971@nixpkgs.nixlore.dev>
In-Reply-To: <454997.rc2457325860@nixpkgs.nixlore.dev>
References: <454997@nixpkgs.nixlore.dev> <454997.rc2457325860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454997#discussion_r3029142971
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -198,10 +209,16 @@ rec {
>              #       design/tech debt issue: https://github.com/NixOS/nixpkgs/issues/273815
>              fdrv: overrideResult (x: x.overrideAttrs fdrv);
>          }
> +        // optionalAttrs (result ? __overriders) (
> +          genAttrs (filter (
> +            x: x != "override" && x != "overrideAttrs" && x != "overrideDerivation" && result ? ${x}
> +          ) result.__overriders) (name: fdrv: overrideResult (x: x.${name} fdrv))

> An interesting option here would be to explicitly allow `override` here

Could you please elaborate?

We cannot implement the `override` attribute with `overrideResult` in `lib.makeOverridable`. It will always get overwritten.

As for `overrideAttrs`, we could do it here instead of defining explicitly above, but I'm worried about the potential performance implication.
