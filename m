From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Sun, 05 Apr 2026 07:57:43 +0000
Message-ID: <506231.rc3036557652@nixpkgs.nixlore.dev>
In-Reply-To: <506231.rc3035962343@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.rc3035962343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3036557652
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    substituteInPlace src/decoder_timidity.c \
> +      --replace-fail '"/etc/timidity.cfg"' '"${timidity}/share/timidity/timidity.cfg"'
> +  '';
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "SDLMIXER_STRICT" true)
> +    (lib.cmakeBool "SDLMIXER_VENDORED" false)
> +    (lib.cmakeBool "SDLMIXER_DEPS_SHARED" false)

Sorry for the back and forth but this should be always `false`. By "shared" they mean using `dlopen` instead of linking and we should prefer the latter in nixpkgs to avoid problems with runpath.
