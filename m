From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Mon, 24 Nov 2025 16:27:23 +0000
Message-ID: <462164.rc2556956670@nixpkgs.nixlore.dev>
In-Reply-To: <462164.rc2556855427@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev> <462164.rc2556855427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#discussion_r2556956670
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -22,37 +24,38 @@
> [...]
> +          ${stdenvNoCC.shellDryRun} "$target"
> +          runHook postCheck
> +        '';
> +      meta = {
>          description = "Script used to obtain source hashes for fetch${tool}";
> -        maintainers = with maintainers; [ bennofs ];
> -        platforms = platforms.unix;
> +        maintainers = with lib.maintainers; [ bennofs ];

I would not mind it…
