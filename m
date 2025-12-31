From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starfox64recomp: init at 1.0.3
Date: Wed, 31 Dec 2025 20:39:54 +0000
Message-ID: <474000.rc2655870508@nixpkgs.nixlore.dev>
In-Reply-To: <474000.patch.08380305f1e4@nixpkgs.nixlore.dev>
References: <474000@nixpkgs.nixlore.dev> <474000.patch.08380305f1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474000#discussion_r2655870508
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starfox64recomp/package.nix b/pkgs/by-name/st/starfox64recomp/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +  # This is needed as Starfox64Recompiled will segfault when not run from the same
> +  # directory as the binary. It also used to exit when run without X11. Recent rt64
> +  # updates enabled wayland support, but leave the option to disable this on the
> +  # application level if desired.
> +  postFixup = ''
> +    wrapProgram $out/bin/Starfox64Recompiled --chdir "$out/bin/" \
> +        ${lib.optionalString forceX11 ''--set SDL_VIDEODRIVER x11''}

I would drop the `forceX11` override, it's a generic flag that works for any SDL app, nothing starfox specific.
