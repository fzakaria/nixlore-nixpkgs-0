From: "DisguisedPigeon" <DisguisedPigeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Swap: Ensure directory existence before creating swapfile with dd
Date: Fri, 31 Oct 2025 11:45:02 +0000
Message-ID: <439965.rc2481150738@nixpkgs.nixlore.dev>
In-Reply-To: <439965.rc2480443135@nixpkgs.nixlore.dev>
References: <439965@nixpkgs.nixlore.dev> <439965.rc2480443135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439965#discussion_r2481150738
X-GitHub-Login: DisguisedPigeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -300,6 +300,7 @@ in
>                    chattr +C "$DEVICE" 2>/dev/null || true
>  
>                    echo "Creating swap file using dd and mkswap."
> +                  mkdir -p $(dirname $DEVICE)

running shellcheck locally it notified another issue and I've fixed it. I just swapped out the nix expressions with an example value though
