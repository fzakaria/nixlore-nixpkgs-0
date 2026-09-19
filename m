From: "r0chd" <r0chd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: make package more configurable
Date: Sat, 19 Sep 2026 17:19:45 +0000
Message-ID: <564017.rc4053977682@nixpkgs.nixlore.dev>
In-Reply-To: <564017.rc4049068363@nixpkgs.nixlore.dev>
References: <564017@nixpkgs.nixlore.dev> <564017.rc4049068363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564017#discussion_r4053977682
X-GitHub-Login: r0chd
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

```nix
{ ...,
  withLogind ? false,
  withSystemd ? withLogind,
  withUpower ? true,
  withNetworkManager ? true,
}
```

should it be done like so? I feel like system that doesnt run logind or systemd might be more common than one that runs systemd but no logind
