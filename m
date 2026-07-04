From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/fixed-point-arguments: add an example of wrapping with transformDrv and miscelaneous fixes
Date: Sat, 04 Jul 2026 00:13:43 +0000
Message-ID: <537881.rc3522269343@nixpkgs.nixlore.dev>
In-Reply-To: <537881.rc3519872603@nixpkgs.nixlore.dev>
References: <537881@nixpkgs.nixlore.dev> <537881.rc3519872603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537881#discussion_r3522269343
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -65,3 +74,72 @@ To apply extra changes to the result derivation, pass `transformDrv` to `lib.ext
> [...]
> +lib.extendMkDerivation {
> +  constructDrv = stdenvNoCC.mkDerivation;
> +
> +  excludeDrvArgNames = [
> +    "bar"
> +  ];
> +
> +  extendDrvArgs =

resholve-utils is currently the only one that uses this pattern in Nixpkgs.
The experience working with the resholve people is one of the motivation behind adding this example -- it is not immediately apparent that we can use `transformDrv` like this, and people would try very hard hacking `constructDrv` to achieve similar results.

`fetchCargoVendor` is one of the fetchers who has a wrapper, which suits this pattern. Still, the change hasn't landed yet. (PR #538272 )
