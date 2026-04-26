From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: fix btctl noninteractive regression
Date: Sun, 26 Apr 2026 03:23:59 +0000
Message-ID: <513361.rc3142922514@nixpkgs.nixlore.dev>
In-Reply-To: <513361.rc3142906013@nixpkgs.nixlore.dev>
References: <513361@nixpkgs.nixlore.dev> <513361.rc3142906013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513361#discussion_r3142922514
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -32,10 +32,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      hash = "sha256-IW7P/o4nrIrh8807diCNzEVijRzgQfdMPNRF86oUPSg=";
> +    })
> +    # https://github.com/bluez/bluez/issues/1896
> +    # Remove in the next release
> +    (fetchpatch2 {
> +      name = "fix-btctl-noninteractive-regression";
> +      url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=b33e923b55e4d0e9d78a83cfcb541fd1f687ef54";
> +      hash = "sha256-fF57c3bbsO2cbDN/v7gMToW7ZlDRQ/SlRsk1rWhPC7g=";

I can get to this hash using `nix hash convert sha256:$(nix-prefetch-url 'https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=b33e923b55e4d0e9d78a83cfcb541fd1f687ef54')` but fetchpatch2 is doing something? different.
