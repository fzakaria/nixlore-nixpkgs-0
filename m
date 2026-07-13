From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Mon, 13 Jul 2026 15:49:47 +0000
Message-ID: <541027.rc3572071641@nixpkgs.nixlore.dev>
In-Reply-To: <541027.patch.be9a23a3b2db@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev> <541027.patch.be9a23a3b2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#discussion_r3572071641
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
> @@ -130,12 +137,15 @@ buildGoModule (finalAttrs: {
> [...]
> +    tests.nixos = nixosTests.llama-swap;
> +
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "--subpackage"
> +        "ui"
> +      ];
> +    };

This formatting change was unnecessary
