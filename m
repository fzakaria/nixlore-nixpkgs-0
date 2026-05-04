From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: fix btctl noninteractive regression
Date: Mon, 04 May 2026 13:45:20 +0000
Message-ID: <513361.rc3181972783@nixpkgs.nixlore.dev>
In-Reply-To: <513361.patch.54b0b6031c7c@nixpkgs.nixlore.dev>
References: <513361@nixpkgs.nixlore.dev> <513361.patch.54b0b6031c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513361#discussion_r3181972783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -32,10 +32,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        name = "static.patch";
>        url = "https://lore.kernel.org/linux-bluetooth/20250703182908.2370130-1-hi@alyssa.is/raw";
> -      hash = "sha256-4Yz3ljsn2emJf+uTcJO4hG/YXvjERtitce71TZx5Hak=";
> +      hash = "sha256-IW7P/o4nrIrh8807diCNzEVijRzgQfdMPNRF86oUPSg=";
> +    })
> +    # https://github.com/bluez/bluez/issues/1896
> +    # Remove in the next release
> +    (fetchpatch2 {

Do we also need https://github.com/bluez/bluez/commit/21e13976f2e375d701b8b7032ba5c1b2e56c305f ?
