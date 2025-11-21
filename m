From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoscope: fix aarch64-linux eval
Date: Fri, 21 Nov 2025 23:46:13 +0000
Message-ID: <463877.rc2551260605@nixpkgs.nixlore.dev>
In-Reply-To: <463877.patch.29ef0be5c7c9@nixpkgs.nixlore.dev>
References: <463877@nixpkgs.nixlore.dev> <463877.patch.29ef0be5c7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463877#discussion_r2551260605
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aa/aapt/package.nix b/pkgs/by-name/aa/aapt/package.nix
> @@ -52,11 +52,7 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      maintainers = with lib.maintainers; [ linsui ];
>      teams = [ lib.teams.android ];
> -    platforms = lib.platforms.unix;
> -    badPlatforms = [
> -      # The linux executable only supports x86_64
> -      "aarch64-linux"
> -    ];
> +    platforms = [ "x86_64-linux" ];

That's not really correct as darwin is also supported.
