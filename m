From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.12.0-unstable-2025-10-13
Date: Tue, 28 Oct 2025 06:39:48 +0000
Message-ID: <456277.rc2468101577@nixpkgs.nixlore.dev>
In-Reply-To: <456277.rc2467821289@nixpkgs.nixlore.dev>
References: <456277@nixpkgs.nixlore.dev> <456277.rc2467821289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456277#discussion_r2468101577
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
> @@ -36,15 +36,28 @@ buildGoModule (finalAttrs: {
>      set -e
>    '';
>  
> +  preCheck = ''
> +    # remove tests that require internet access
> +    find -name net_test.go -exec rm '{}' \;

A bit weird to me as potential future tests may not use the name net_test.go.
