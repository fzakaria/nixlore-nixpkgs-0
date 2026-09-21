From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-greeter: make package more configurable
Date: Mon, 21 Sep 2026 14:04:10 +0000
Message-ID: <564017.rc4062872054@nixpkgs.nixlore.dev>
In-Reply-To: <564017.rc4049068363@nixpkgs.nixlore.dev>
References: <564017@nixpkgs.nixlore.dev> <564017.rc4049068363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564017#discussion_r4062872054
X-GitHub-Login: Pandapip1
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

I'd say keep all features enabled by default and only disable them when the user has explicitly requested that they be disabled

```
{
  ...,
  withLogind ? true,
  withSystemd ? true,
  withUpower ? true,
  withNetworkManager ? true,
}
```
