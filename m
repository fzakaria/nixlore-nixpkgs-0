From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 258.3 -> 259
Date: Thu, 18 Dec 2025 12:54:11 +0000
Message-ID: <472008.rc2630961854@nixpkgs.nixlore.dev>
In-Reply-To: <472008.patch.49213e95621c@nixpkgs.nixlore.dev>
References: <472008@nixpkgs.nixlore.dev> <472008.patch.49213e95621c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472008#discussion_r2630961854
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -788,7 +779,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>    );
>  
> -  doCheck = true;
> +  doCheck = false;

This reverts https://github.com/NixOS/nixpkgs/pull/404902#issuecomment-3670099066

Without this I get linker errors. And we have `withTests = false` anyway so I don't think this did anything useful in `258.2` in the first place.

systemd tests on NixOS is probably a multiple-month engineering effort as it's full of hardcoded FHS assumptions and requires mkosi. Neither of which work on NixOS
