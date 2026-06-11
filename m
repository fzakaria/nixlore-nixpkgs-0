From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: add manual purl matches
Date: Thu, 11 Jun 2026 18:03:01 +0000
Message-ID: <530795.rc3398069450@nixpkgs.nixlore.dev>
In-Reply-To: <530795@nixpkgs.nixlore.dev>
References: <530795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530795#discussion_r3398069450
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

What is the reason/motivation/usecase for adding this?

`pkgs.adminer.src.url` is already `https://github.com/vrana/adminer/releases/download/v${finalAttrs.version}/adminer-${finalAttrs.version}.zip`, so these `purlParts` don't really add any new information: all this could already be inferred from `pkgs.adminer.src.url` by whatever tooling that would process this information.

I see you used AI to come up with the identifiers. I think it can make sense to use AI for discovering additional equivalences/relationships between identifiers. I don't think those should live in nixpkgs though. I think the metadata in nixpkgs should be carefully-curated by the maintainers/community, not AI-generated. The AI input can be part of whatever tool you use to post-process the information you get from nixpkgs.
