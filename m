From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ironwail: modernize, fix mods
Date: Fri, 30 Oct 2026 15:29:53 +0000
Message-ID: <580996.rc4425348015@nixpkgs.nixlore.dev>
In-Reply-To: <580996.rc4425055656@nixpkgs.nixlore.dev>
References: <580996@nixpkgs.nixlore.dev> <580996.rc4425055656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580996#discussion_r4425348015
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironwail/package.nix b/pkgs/by-name/ir/ironwail/package.nix
> @@ -64,31 +71,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  preInstall = ''
> -    mkdir -p "$out/bin"
> -    mkdir -p "$out/share/quake"
> -    substituteInPlace Makefile --replace-fail "cp ironwail.pak /usr/local/games/quake" "cp ironwail.pak $out/share/quake/ironwail.pak"
> -    substituteInPlace Makefile --replace-fail "/usr/local/games/quake" "$out/bin/ironwail"
> -  '';
> +  env.SDL_CONFIG = lib.getExe' (lib.getDev SDL2) "sdl2-config";

No worries. My understanding is `env` is less preferred to use than a make flag, so not a problem. Just 'cause something looks better isn't a great reason to change the build. (And beauty is in the eye of the beholder, of course.)
