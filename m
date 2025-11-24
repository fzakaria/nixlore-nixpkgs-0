From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Mon, 24 Nov 2025 15:59:32 +0000
Message-ID: <462164.rc2556855427@nixpkgs.nixlore.dev>
In-Reply-To: <462164.patch.7e5bb170f70d@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev> <462164.patch.7e5bb170f70d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#discussion_r2556855427
X-GitHub-Login: philiptaron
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

Add yourself?
