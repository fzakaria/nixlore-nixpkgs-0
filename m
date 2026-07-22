From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: add manual purl matches
Date: Wed, 22 Jul 2026 07:26:32 +0000
Message-ID: <530795.rc3628296486@nixpkgs.nixlore.dev>
In-Reply-To: <530795.rc3398069450@nixpkgs.nixlore.dev>
References: <530795@nixpkgs.nixlore.dev> <530795.rc3398069450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530795#discussion_r3628296486
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adminer/package.nix b/pkgs/by-name/ad/adminer/package.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchurl {
>      url = "https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip";
>      hash = "sha256-nzMc1Iq9YxaKh4oYTCox5vVqV2yUn0o7XqMTLmTWkXs=";
> +    meta.identifiers.purlParts = {
> +      type = "github";
> +      spec = "vrana/adminer@${finalAttrs.version}";
> +    };

> This PR covers exclusively the cases where automatic inference cannot work. That is the entire point.

I would *like* this PR to cover exclusively the cases where automatic inference cannot work, but I'm unconvinced that `github:vrana/adminer@${finalAttrs.version}` cannot be inferred from `https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip`.

> The PURL is not always derivable from the URL
>
> Several cases in this PR make this concrete:
>
>    arma3-unix-launcher downloads SteamworksSDK-v1.53.0_x64.zip from julianxhokaxhiu/SteamworksSDKCI. No regex over the parent package's URL can produce the correct PURL namespace — only the maintainer knows
>    this is the right upstream identity for that build dependency.
>    arrow-cpp embeds a pinned jemalloc-5.3.0.tar.bz2 at its own independent version, separate from Arrow's version.
>    bloodhound-ce has separate embedded downloads for SharpHound and AzureHound at their own version pins.
>
> These require human knowledge. A URL scanner cannot know that julianxhokaxhiu/SteamworksSDKCI is the authoritative PURL namespace for that SDK.

Exactly. For those specifying the Purl makes sense.

> just as an example, the variety / complexity of different url schemas:

I'm sure we can find _some_ patterns in there that can be handled in code instead
