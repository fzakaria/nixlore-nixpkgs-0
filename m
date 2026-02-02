From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: add option for disabling vulkan and libusb dependencies
Date: Mon, 02 Feb 2026 03:28:41 +0000
Message-ID: <485834.rc2752388659@nixpkgs.nixlore.dev>
In-Reply-To: <485834.rc2750661748@nixpkgs.nixlore.dev>
References: <485834@nixpkgs.nixlore.dev> <485834.rc2750661748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485834#discussion_r2752388659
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

Just to check, this is a change you *want* me to make on this PR specifically?

Doing this feels like a bit of a hack that would add tech-debt to the repo. None of the other flags are defined that way, and it would break if the default values change with an update. I could see this as a short-term thing (eg. either for a release backport, or just until the next SDL update), but I'd be concerned about doing this long-term.
