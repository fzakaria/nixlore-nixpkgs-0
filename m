From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.makeOverridable: observe `<result>.__overriders`
Date: Thu, 23 Oct 2025 20:59:06 +0000
Message-ID: <454997.rc2457325860@nixpkgs.nixlore.dev>
In-Reply-To: <454997.patch.4bd7f344aa3b@nixpkgs.nixlore.dev>
References: <454997@nixpkgs.nixlore.dev> <454997.patch.4bd7f344aa3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454997#discussion_r2457325860
X-GitHub-Login: emilazy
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

An interesting option here would be to explicitly allow `override` here, which could potentially be used to allow migrating `foo = bar.override { … };` definitions into `by-name` without breaking override interfaces. However, there are other complications there, with regards to the `mirrorArgs` stuff. (I got something to allow composing override interfaces working locally, but wasn’t entirely happy with the trade-offs.)
