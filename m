From: "jujb233" <jujb233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Fri, 10 Apr 2026 05:17:59 +0000
Message-ID: <506231.rc3062214183@nixpkgs.nixlore.dev>
In-Reply-To: <506231.rc3038492538@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.rc3038492538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3062214183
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

Okay, let me clarify what I meant. What I'm trying to say is mpg123 offers more comprehensive MP3 decoding features, benefits fromactive upstream maintenance, and provides wider compatibility with various MP3 bitstreams. Using the built-in dr_mp3 decoder may introduce subtle decoding discrepancies or lack support for certain MP3 variants. Therefore, dr_mp3 should only be used as a fallback when mpg123 is not available on the target system.I've updated the comments.
