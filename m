From: "Mop-u" <Mop-u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Thu, 22 Oct 2026 13:47:27 +0000
Message-ID: <575988.rc4349105477@nixpkgs.nixlore.dev>
In-Reply-To: <575988.rc4349061988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev> <575988.rc4349061988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#discussion_r4349105477
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime/package.nix b/pkgs/by-name/qu/quartus-prime/package.nix
> @@ -24,16 +24,18 @@
> [...]
> +    variant = if variant == "variant-unselected" then "lite" else variant;
>    },
>    extraProfile ? "",
>  }:
>  
>  let
> +  configured = variant != "variant-unselected";
> +  variant' = if configured then variant else "lite";

sounds good, I'll leave you to it :+1:
