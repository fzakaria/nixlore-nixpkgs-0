From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nh: Add options for specific flakes
Date: Thu, 31 Jul 2025 16:38:17 +0000
Message-ID: <429190.rc2245876041@nixpkgs.nixlore.dev>
In-Reply-To: <429190.patch.78a645a3fe86@nixpkgs.nixlore.dev>
References: <429190@nixpkgs.nixlore.dev> <429190.patch.78a645a3fe86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429190#discussion_r2245876041
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -79,18 +112,39 @@ in
> [...]
> +        message = "nh.${name} must be a directory, not a nix file";
> +      })
> +      [
> +        "darwinFlake"
> +        "flake"
> +        "homeFlake"
> +        "osFlake"
> +      ]

```suggestion
      (map
        (name: {
          assertion = cfg.${name} != null -> !(lib.hasSuffix ".nix" cfg.${name});
          message = "nh.${name} must be a directory, not a nix file";
        })
        [
          "darwinFlake"
          "flake"
          "homeFlake"
          "osFlake"
        ]
      )
```
