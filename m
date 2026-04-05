From: "jujb233" <jujb233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Sun, 05 Apr 2026 01:34:57 +0000
Message-ID: <506231.rc3036268246@nixpkgs.nixlore.dev>
In-Reply-To: <506231.rc3035962343@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.rc3035962343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3036268246
X-GitHub-Login: jujb233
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

Thanks for your suggestion.I fixed it in commit a060124.
