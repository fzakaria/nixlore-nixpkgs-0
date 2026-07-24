From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: rename derivation; remove rec; add version; reorganize
Date: Fri, 24 Jul 2026 12:27:41 +0000
Message-ID: <544574.rc3645298393@nixpkgs.nixlore.dev>
In-Reply-To: <544574.rc3631081292@nixpkgs.nixlore.dev>
References: <544574@nixpkgs.nixlore.dev> <544574.rc3631081292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544574#discussion_r3645298393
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

Quickly trying this out It does apply the new values on top of the previous ones but having them empty just errors it out from being empty instead of using the default.
