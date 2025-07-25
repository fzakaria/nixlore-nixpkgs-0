From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.3.0
Date: Fri, 25 Jul 2025 12:01:46 +0000
Message-ID: <427561.rc2230910302@nixpkgs.nixlore.dev>
In-Reply-To: <427561.rc2230065450@nixpkgs.nixlore.dev>
References: <427561@nixpkgs.nixlore.dev> <427561.rc2230065450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427561#discussion_r2230910302
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assetripper/package.nix b/pkgs/by-name/as/assetripper/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "--add-flags"
> +    "--log=false"
> +  ];
> +
> +  # Make the main executable available under a more intuitive name.
> +  # Patch some prebuilt libraries fetched via NuGet.
> +  fixupPhase = ''
> +    ln -rs $out/bin/AssetRipper.GUI.Free $out/bin/AssetRipper

I moved it out of `postInstall` because at that point the script hasn't yet been created, so it's creating a dead link.
