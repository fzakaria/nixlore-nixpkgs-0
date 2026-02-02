From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: add option for disabling vulkan and libusb dependencies
Date: Mon, 02 Feb 2026 15:19:26 +0000
Message-ID: <485834.rc2754879129@nixpkgs.nixlore.dev>
In-Reply-To: <485834.rc2750661748@nixpkgs.nixlore.dev>
References: <485834@nixpkgs.nixlore.dev> <485834.rc2750661748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485834#discussion_r2754879129
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -170,6 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      (lib.cmakeBool "SDL_ALSA" alsaSupport)
>      (lib.cmakeBool "SDL_DBUS" dbusSupport)
> +    (lib.cmakeBool "SDL_HIDAPI_LIBUSB" libusbSupport)

Sorry for the confusion, I should have been more clear. This is totally optional and the PR is good as is.

You are right that this is a hack and would need to be cleaned up later. It's somewhat common to do this for packages that cause mass rebuilds, e.g., for sdl3 it was done in https://github.com/NixOS/nixpkgs/pull/460307 and later cleaned up in https://github.com/NixOS/nixpkgs/pull/475854. I proposed it so that you wouldn't have to wait for the next staging cycle before using it in the `terraria-server` recipe.
