From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nh: Add options for specific flakes
Date: Wed, 30 Jul 2025 07:27:40 +0000
Message-ID: <429190.rc2241771455@nixpkgs.nixlore.dev>
In-Reply-To: <429190.patch.78a645a3fe86@nixpkgs.nixlore.dev>
References: <429190@nixpkgs.nixlore.dev> <429190.patch.78a645a3fe86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429190#discussion_r2241771455
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -84,13 +117,44 @@ in
> [...]
> +        {
> +          NH_HOME_FLAKE = cfg.homeFlake;
> +        }
> +        lib.mkIf
> +        (cfg.darwinFlake != null)
> +        {
> +          NH_DARWIN_FLAKE = cfg.darwinFlake;
> +        }

```suggestion
        (lib.mkIf (cfg.flake != null) {
          NH_FLAKE = cfg.flake;
        })
        (lib.mkIf (cfg.osFlake != null) {
          NH_OS_FLAKE = cfg.osFlake;
        })
        (lib.mkIf (cfg.homeFlake != null) {
          NH_HOME_FLAKE = cfg.homeFlake;
        })
        (lib.mkIf (cfg.darwinFlake != null) {
          NH_DARWIN_FLAKE = cfg.darwinFlake;
        })
```
