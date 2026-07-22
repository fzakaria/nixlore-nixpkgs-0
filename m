From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: rename derivation; remove rec; add version; reorganize
Date: Wed, 22 Jul 2026 19:00:10 +0000
Message-ID: <544574.rc3633009940@nixpkgs.nixlore.dev>
In-Reply-To: <544574.rc3631081292@nixpkgs.nixlore.dev>
References: <544574@nixpkgs.nixlore.dev> <544574.rc3631081292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544574#discussion_r3633009940
X-GitHub-Login: corngood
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

> sorry if this mention is impolite

not at all

I'm sure we could come up with some sort of way to allow this in `buildDotnetModule`.

Do both `InformationalVersion` and `Version` cause a problem if set individually?  What if we rearranged things so the user provided args were last, and you could specify them multiple times?  Would setting them a second time to an empty string solve the problem?
