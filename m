From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Fri, 03 Apr 2026 07:27:57 +0000
Message-ID: <506231.rc3031803486@nixpkgs.nixlore.dev>
In-Reply-To: <506231.patch.431c40bb4bd0@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.patch.431c40bb4bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3031803486
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  meta = {
> +    description = "SDL audio mixer library for SDL3";
> +    homepage = "https://github.com/libsdl-org/SDL_mixer";
> +    changelog = "https://github.com/libsdl-org/SDL_mixer/releases/tag/release-${finalAttrs.version}";
> +    license = lib.licenses.zlib;
> +    maintainers = with lib.maintainers; [ jujb233 ];
> +    teams = [ lib.teams.sdl ];
> +    inherit (sdl3.meta) platforms;

`meta.platforms` is inherited from `sdl3.meta`, which includes Windows, but this derivation unconditionally depends on packages that are Unix-only (e.g. `fluidsynth` and `timidity` both have `platforms = lib.platforms.unix`). This mismatch can cause build failures on non-Unix platforms. Consider setting `meta.platforms = lib.platforms.unix;` (like `SDL2_mixer`) or making the corresponding dependencies/CMake features conditional and keeping platforms broader only when supported.
```suggestion
    platforms = lib.platforms.unix;
```
