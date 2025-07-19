From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Sat, 19 Jul 2025 07:13:10 +0000
Message-ID: <426525.rc2217183439@nixpkgs.nixlore.dev>
In-Reply-To: <426525.patch.9d4bbcda3a04@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.patch.9d4bbcda3a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2217183439
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira/package.nix b/pkgs/by-name/ph/phira/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  # There are some assets that the developer put in gitignore but are required to launch the game,
> +  # so we grab them from the binary release.
> +  bin-src = fetchurl {
> +    url = "https://github.com/TeamFlos/phira/releases/download/v${version}/Phira-windows-v${version}.zip";
> +    hash = "sha256-iVwfuqU/jTPULjCtaPOcnYLNJZzEzFjvM0PqEGULLCw=";
> +  };
> +in
> +rustPlatform.buildRustPackage {

I suggest finalAttrs instead of let in
