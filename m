From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: add option for disabling vulkan and libusb dependencies
Date: Sun, 01 Feb 2026 07:17:41 +0000
Message-ID: <485834.rc2750661748@nixpkgs.nixlore.dev>
In-Reply-To: <485834.patch.2dbe4ef0e682@nixpkgs.nixlore.dev>
References: <485834@nixpkgs.nixlore.dev> <485834.patch.2dbe4ef0e682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485834#discussion_r2750661748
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

You can avoid mass rebuilds and target `master` by adding these flags conditionally:
```nix
cmakeFlags = [
    # ... 
  ] ++ lib.optional (!libusbSupport) (lib.cmakeBool "SDL_HIDAPI_LIBUSB" false);
```
