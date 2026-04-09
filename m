From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Thu, 09 Apr 2026 20:26:36 +0000
Message-ID: <471330.rc3060464563@nixpkgs.nixlore.dev>
In-Reply-To: <471330.rc3060363142@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev> <471330.rc3060363142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#discussion_r3060464563
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -412,6 +412,16 @@ in
>          '';
>        };
>  
> +      enableRecommendedAlgorithms = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;

Funny way to get the defaults I just discovered: `sshd -f /dev/null -G | grep -Ei 'KexAlgorithms|Ciphers|MACs'`
