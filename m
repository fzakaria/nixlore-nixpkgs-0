From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meandmyshadow: init at 0-unstable-2024-12-12
Date: Sun, 31 May 2026 11:06:28 +0000
Message-ID: <525227.rc3330103180@nixpkgs.nixlore.dev>
In-Reply-To: <525227.rc3319003173@nixpkgs.nixlore.dev>
References: <525227@nixpkgs.nixlore.dev> <525227.rc3319003173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525227#discussion_r3330103180
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meandmyshadow/package.nix b/pkgs/by-name/me/meandmyshadow/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      --replace-fail 'typedef struct _Mix_Music Mix_Music;' \
> +                    'typedef struct Mix_Music Mix_Music;'
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/meandmyshadow \
> +      --set SDL_VIDEODRIVER x11
> +  '';

aha, it's `--run`
```suggestion
  postFixup = ''
    wrapProgram $out/bin/meandmyshadow --run \
    'if [ "$WAYLAND_DISPLAY" ]; then
      SDL_VIDEODRIVER=wayland
    elif [ "$DISPLAY" ]; then
      SDL_VIDEODRIVER=x11
    fi
    export SDL_VIDEODRIVER'
  '';
```
which results in
```sh
#! /nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash -e
if [ "$WAYLAND_DISPLAY" ]; then
  SDL_VIDEODRIVER=wayland
elif [ "$DISPLAY" ]; then
  SDL_VIDEODRIVER=x11
fi
export SDL_VIDEODRIVER
exec -a "$0" "/nix/store/hzqlr9l42ccrnmm50viyjx0z1j6nc2lm-meandmyshadow-0.5a-unstable-2024-12-12/bin/.meandmyshadow-wrapped"  "$@" 
```
