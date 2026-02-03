From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: add option for disabling vulkan and libusb dependencies
Date: Tue, 03 Feb 2026 07:03:34 +0000
Message-ID: <485834.rc2757536238@nixpkgs.nixlore.dev>
In-Reply-To: <485834.rc2750661748@nixpkgs.nixlore.dev>
References: <485834@nixpkgs.nixlore.dev> <485834.rc2750661748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485834#discussion_r2757536238
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -170,6 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      (lib.cmakeBool "SDL_ALSA" alsaSupport)
>      (lib.cmakeBool "SDL_DBUS" dbusSupport)
> +    (lib.cmakeBool "SDL_HIDAPI_LIBUSB" libusbSupport)

That makes sense. Since there's precedent for doing this (and there's a history of actually cleaning it up later), I think it makes sense to go ahead and do this. If figure that cleaning this up could be done as part of a future update PR (or even as its own PR once this gets merged back into staging).

EDIT: Huh, making this change did lower the number of rebuilds from 3336 to 1188, but that's still in the realm of a mass-rebuild. Is there something else here that's causing the upstream dependencies to rebuild?
