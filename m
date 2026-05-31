From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meandmyshadow: init at 0-unstable-2024-12-12
Date: Sun, 31 May 2026 07:51:36 +0000
Message-ID: <525227.rc3329887281@nixpkgs.nixlore.dev>
In-Reply-To: <525227.rc3319003173@nixpkgs.nixlore.dev>
References: <525227@nixpkgs.nixlore.dev> <525227.rc3319003173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525227#discussion_r3329887281
X-GitHub-Login: yet-another-npc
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

yes, during the testing the game it failed to initialized the renderer under wayland. I used <mark>SDL_VIDEODRIVER=x11</mark> to force X11. Is this correct approach or should we explicitly add instruction for user to use above env var to run it?
