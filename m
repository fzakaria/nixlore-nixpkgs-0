From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neverball: add support for darwin
Date: Tue, 30 Dec 2025 20:35:38 +0000
Message-ID: <475399.rc2653860790@nixpkgs.nixlore.dev>
In-Reply-To: <475399.patch.2ce53c31d230@nixpkgs.nixlore.dev>
References: <475399@nixpkgs.nixlore.dev> <475399.patch.2ce53c31d230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475399#discussion_r2653860790
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
> @@ -57,8 +79,23 @@ stdenv.mkDerivation rec {
> [...]
> -    cp neverputt $out/bin
> +    ${
> +      if stdenv.hostPlatform.isDarwin then
> +        ''
> +          mkdir -p $out/Applications/Never{ball,putt}.app/Contents/{MacOS,Resources}
> +          for game in ball putt; do
> +            cp never$game $out/Applications/Never$game.app/Contents/MacOS/Never$game
> +            makeWrapper $out/Applications/Never$game.app/Contents/MacOS/Never$game $out/bin/never$game

I used `makeWrapper` instead of `ln -s` so it shows the correct icon in the Dock.
