From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: fix btctl noninteractive regression
Date: Mon, 04 May 2026 13:56:27 +0000
Message-ID: <513361.rc3182048734@nixpkgs.nixlore.dev>
In-Reply-To: <513361.rc3181972783@nixpkgs.nixlore.dev>
References: <513361@nixpkgs.nixlore.dev> <513361.rc3181972783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513361#discussion_r3182048734
X-GitHub-Login: kybe236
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

doesn't look like it because it references a different issue in the commit. i could include it which would need to adjust the first patch as they are conflicting. probably would need then to be merged into a single patch.

gonna try to do it tho whenever i got time.
