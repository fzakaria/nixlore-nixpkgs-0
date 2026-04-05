From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Sun, 05 Apr 2026 07:54:37 +0000
Message-ID: <506231.rc3036555165@nixpkgs.nixlore.dev>
In-Reply-To: <506231.patch.431c40bb4bd0@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.patch.431c40bb4bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3036555165
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    (lib.cmakeBool "SDLMIXER_EXAMPLES" false)
> +
> +    # Prefer system codec libraries over built-in single-header decoders.
> +    (lib.cmakeBool "SDLMIXER_FLAC_LIBFLAC" true)
> +    # Prefer libFLAC for feature parity with other distros and better diagnostics.
> +    (lib.cmakeBool "SDLMIXER_FLAC_DRFLAC" false)
> +    (lib.cmakeBool "SDLMIXER_MP3_MPG123" true)
> +    # Prefer mpg123 to avoid mixing in the built-in dr_mp3 implementation.

What does "mixing in" mean here?
