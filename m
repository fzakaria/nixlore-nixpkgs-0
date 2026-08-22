From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Sat, 22 Aug 2026 22:17:14 +0000
Message-ID: <550580.rc3837145958@nixpkgs.nixlore.dev>
In-Reply-To: <550580.rc3837034474@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.rc3837034474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3837145958
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -19,6 +19,70 @@ let
> [...]
> +          (optStr argumentNames "--argument-names=${toString argumentNames}")
> +        ];
> +    in
> +    {
> +      name = "fish/functions/${name}.fish";
> +      value.source = indentFishFile "${name}.fish" ''
> +        function ${name}${modifiers}
> +          ${lib.removeSuffix "\n" value.body}

Good catch , thank you
