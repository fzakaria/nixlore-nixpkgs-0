From: "jujb233" <jujb233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Mon, 06 Apr 2026 08:41:47 +0000
Message-ID: <506231.rc3038620404@nixpkgs.nixlore.dev>
In-Reply-To: <506231.rc3038492538@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.rc3038492538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3038620404
X-GitHub-Login: jujb233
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
> +    # Prefer mpg123 to avoid using the built-in dr_mp3 decoder implementation.

I think we should prioritize the system MPG123 over the built-in dr_mp3 for broader compatibility and wider usage range. Using the built-in dr_mp3 might lead to inconsistencies between the two backend implementations, which could cause unexpected behavior across different environments.
