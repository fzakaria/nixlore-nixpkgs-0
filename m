From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: make package more configurable
Date: Mon, 21 Sep 2026 23:25:18 +0000
Message-ID: <564017.rc4067240727@nixpkgs.nixlore.dev>
In-Reply-To: <564017.rc4049068363@nixpkgs.nixlore.dev>
References: <564017@nixpkgs.nixlore.dev> <564017.rc4049068363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564017#discussion_r4067240727
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -37,7 +40,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  buildNoDefaultFeatures = true;
> +
> +  cargoBuildFlags = [ "--workspace" ];
> +
> +  buildFeatures =
> +    lib.optionals withLogind [ "logind" ]
> +    ++ lib.optionals withUpower [ "upower" ]
> +    ++ lib.optionals withNetworkManager [ "networkmanager" ];

Keep they all `true` by default, as this is how it is in [upstream](https://github.com/pop-os/cosmic-greeter/blob/ff31b59b7d0b3f2e219c4bc3598a5bac02ac4e6e/Cargo.toml#L97)
