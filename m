From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.2.84.475.ga1a748ff -> 1.2.86.502.g8cd7fb22
Date: Wed, 20 May 2026 07:14:48 +0000
Message-ID: <522160.rc3271922222@nixpkgs.nixlore.dev>
In-Reply-To: <522160.patch.70d96ef26f7c@nixpkgs.nixlore.dev>
References: <522160@nixpkgs.nixlore.dev> <522160.patch.70d96ef26f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522160#discussion_r3271922222
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
> @@ -144,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchurl {
>      name = "spotify-${finalAttrs.version}-${finalAttrs.rev}.snap";
>      url = "https://api.snapcraft.io/api/v1/snaps/download/pOBIoZ2LrCB3rDohMxoYGnbN14EHOgD7_${finalAttrs.rev}.snap";
> -    hash = "sha512-X9IslXh1MHExJpBu45mXnIowdhmvkBko+fupk23WhKNoUPSR37jbj5Ee4V2ZYKxCtgyDgX8Px1YKynu3KEVUFg==";
> +    hash = "sha256-XhwyaObck6viIvDRXEztlSLja5fsfw5HgHUUQzMehLI=";

The hash was switched from sha512 to sha256, but pkgs/by-name/sp/spotify/update.sh computes and writes a sha512 SRI hash from Snapcraft metadata. This will cause unnecessary churn between update methods; please keep the hash algorithm consistent (either revert to sha512 here, or update the updater script to produce sha256).
