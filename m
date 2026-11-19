From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interlude: 0.7.28.2 -> 0.7.28.9
Date: Thu, 19 Nov 2026 18:14:48 +0000
Message-ID: <584776.rc4633090484@nixpkgs.nixlore.dev>
In-Reply-To: <584776.patch.8392e0e11c6a@nixpkgs.nixlore.dev>
References: <584776@nixpkgs.nixlore.dev> <584776.patch.8392e0e11c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584776#discussion_r4633090484
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interlude/package.nix b/pkgs/by-name/in/interlude/package.nix
> @@ -26,46 +29,48 @@ buildDotnetModule {
> [...]
> -    })
> +    ./fix-paths.patch
>    ];
> 
> +  postPatch = ''
> +    # support .NET 10.0
> +    find . -name '*.fsproj' -exec sed -i \
> +      's|<TargetFramework>net9[.]0</TargetFramework>|<TargetFramework>net10.0</TargetFramework>|g' {} +

Also, we have net9 in nixpkgs, so why do we need to go out of our way to make this use net10?
