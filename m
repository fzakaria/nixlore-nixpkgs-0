From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: rename derivation; remove rec; add version; reorganize
Date: Wed, 22 Jul 2026 22:26:59 +0000
Message-ID: <544574.rc3634236203@nixpkgs.nixlore.dev>
In-Reply-To: <544574.rc3631081292@nixpkgs.nixlore.dev>
References: <544574@nixpkgs.nixlore.dev> <544574.rc3631081292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544574#discussion_r3634236203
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

> Do both `InformationalVersion` and `Version` cause a problem if set individually?

Yes, both are seemingly needed to be set for it to not fail to load the `Robust.LoaderApi` assembly.

>  Would setting them a second time to an empty string solve the problem?

It would fix `Version`, but there would need to be a attribute you could set for `InformationalVersion` as well since its dependent on `version`.

Also the issue only occurs if these flags are set when building `SS14.Loader`.
