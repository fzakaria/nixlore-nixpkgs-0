From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Swap: Ensure directory existence before creating swapfile with dd
Date: Fri, 31 Oct 2025 08:01:43 +0000
Message-ID: <439965.rc2480443135@nixpkgs.nixlore.dev>
In-Reply-To: <439965.r3402951542@nixpkgs.nixlore.dev>
References: <439965@nixpkgs.nixlore.dev> <439965.r3402951542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439965#discussion_r2480443135
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -300,6 +300,7 @@ in
>                    chattr +C "$DEVICE" 2>/dev/null || true
>  
>                    echo "Creating swap file using dd and mkswap."
> +                  mkdir -p $(dirname $DEVICE)

Oh, actually, this needs proper quoting. In fact, we really need to just `enableStrictShellChecks = true;` this whole service. Seems like it has problems.
