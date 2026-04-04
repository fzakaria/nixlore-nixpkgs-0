From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.makeOverridable: observe `<result>.__overriders`
Date: Sat, 04 Apr 2026 18:52:34 +0000
Message-ID: <454997.rc3035919298@nixpkgs.nixlore.dev>
In-Reply-To: <454997.rc2457325860@nixpkgs.nixlore.dev>
References: <454997@nixpkgs.nixlore.dev> <454997.rc2457325860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454997#discussion_r3035919298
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

I can’t directly recall what I was thinking at the time, but I believe that what I meant was that we could allow packages to expose their own `.override` field rather than always overriding it, which lets you `callPackage`/`.override` some other package in `by-name` without having the usual `callPackage` override interface clobber the one you’d like to inherit. (Hence why we have some overrides directly in `all-packages.nix` still.) Though in further thinking about this whole class of problem I decided it was more complicated than that, because sometimes you *don’t* want to clobber the `callPackage` override interface in that way.
