From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Thu, 09 Apr 2026 17:24:09 +0000
Message-ID: <506231.rc3059550627@nixpkgs.nixlore.dev>
In-Reply-To: <506231.rc3038484142@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.rc3038484142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3059550627
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    # Prefer system codec libraries over built-in single-header decoders.
> +    (lib.cmakeBool "SDLMIXER_FLAC_LIBFLAC" true)
> +    # Prefer libFLAC for feature parity with other distros and better diagnostics.
> +    (lib.cmakeBool "SDLMIXER_FLAC_DRFLAC" false)
> +    (lib.cmakeBool "SDLMIXER_MP3_MPG123" true)
> +    # Prefer mpg123 to avoid using the built-in dr_mp3 decoder implementation.
> +    (lib.cmakeBool "SDLMIXER_MP3_DRMP3" false)
> +    (lib.cmakeBool "SDLMIXER_VORBIS_VORBISFILE" true)

I meant that this line is not needed and should be deleted because upstream CMakeFile already sets it to true. Same for other comments in that vein, sorry for being unclear.
