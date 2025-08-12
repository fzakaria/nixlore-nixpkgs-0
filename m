From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccache: add distributed features (dist-client, dist-server)
Date: Tue, 12 Aug 2025 20:03:24 +0000
Message-ID: <433155.rc2271059827@nixpkgs.nixlore.dev>
In-Reply-To: <433155.patch.22b7bcb53726@nixpkgs.nixlore.dev>
References: <433155@nixpkgs.nixlore.dev> <433155.patch.22b7bcb53726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433155#discussion_r2271059827
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
> @@ -34,11 +35,8 @@ rustPlatform.buildRustPackage rec {
> [...]
>      homepage = "https://github.com/mozilla/sccache";
> -    changelog = "https://github.com/mozilla/sccache/releases/tag/v${version}";
> -    maintainers = with lib.maintainers; [
> -      doronbehar
> -      figsoda
> -    ];
> +    changelog = "https://github.com/mozilla/sccache/releases/tag/v${finalAttrs.version}";
> +    maintainers = builtins.attrValues { inherit (lib.maintainers) doronbehar figsoda; };

this is a bit much. at a small scope of maintainers its not that important whether you `with` or not.

thats my bad for letting you go down this path and not properly checking what you ment.
