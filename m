From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pipewire: 1.4.10 -> 1.6.0, pipewire and wireplumber: move to by-name, modernize
Date: Sat, 21 Feb 2026 08:42:43 +0000
Message-ID: <492490.rc2835989618@nixpkgs.nixlore.dev>
In-Reply-To: <492490.patch.a80abe10cd15@nixpkgs.nixlore.dev>
References: <492490@nixpkgs.nixlore.dev> <492490.patch.a80abe10cd15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492490#discussion_r2835989618
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
> @@ -249,8 +265,9 @@ stdenv.mkDerivation (finalAttrs: {
>      patchShebangs doc/*.py
>      patchShebangs doc/input-filter-h.sh
>  
> -    # Remove installed-test that runs forever
> +    # Remove problematic installed-tests
>      sed -i -e "/test-pipewire-alsa-stress/d" pipewire-alsa/tests/meson.build
> +    sed -i -e "/benchmark-aec/d" spa/tests/meson.build

Also, what's wrong with this test? It worked for me.
