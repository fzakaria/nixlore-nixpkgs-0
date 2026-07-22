From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: rename derivation; remove rec; add version; reorganize
Date: Wed, 22 Jul 2026 14:29:58 +0000
Message-ID: <544574.rc3631081292@nixpkgs.nixlore.dev>
In-Reply-To: <544574.patch.d0a8d87dce12@nixpkgs.nixlore.dev>
References: <544574@nixpkgs.nixlore.dev> <544574.patch.d0a8d87dce12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544574#discussion_r3631081292
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
> @@ -57,33 +55,32 @@ buildDotnetModule rec {
> [...]
> -  ];
> +  # Workaround to prevent buildDotnetModule from overriding assembly versions.
> +  # If this is not done it will break Robust.LoaderApi when connecting to a server!
> +  # I do not believe there is any way in nix (apart from overrideAttrs) to do this
> +  preBuild = ''
> +    export version=""
> +    export versionForDotnet=""
> +  '';

@corngood (sorry if this mention is impolite, but you seem to be the maintainer of `buildDotnetModule`)

Is there any easier way to avoid `-p:InformationalVersion` and `-p:Version` being set by `buildDotnetModule`. I was considering just trying to set `versionForDotnet` but that would only impact `-p:Version` and also cannot be replaced except for by using `overrideAttrs`.

Otherwise if there isn't, would that could be contributed to `buildDotnetModule` to allow it, or is it a bit too niche of a hack to be needed in it? I imagine at least allowing for `versionForDotnet`to be set separately _might_ be useful?
