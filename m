From: "jujb233" <jujb233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Fri, 10 Apr 2026 15:43:16 +0000
Message-ID: <506231.rc3065289101@nixpkgs.nixlore.dev>
In-Reply-To: <506231.rc3038488303@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.rc3038488303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3065289101
X-GitHub-Login: jujb233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    (lib.cmakeBool "SDLMIXER_STRICT" true)
> +    (lib.cmakeBool "SDLMIXER_VENDORED" false)
> +    (lib.cmakeBool "SDLMIXER_DEPS_SHARED" false)
> +    (lib.cmakeBool "SDLMIXER_TESTS" finalAttrs.finalPackage.doCheck)
> +    (lib.cmakeBool "SDLMIXER_EXAMPLES" false)
> +
> +    # Prefer system codec libraries over built-in single-header decoders.
> +    (lib.cmakeBool "SDLMIXER_FLAC_LIBFLAC" true)

Oaky,I fixed it. I also deleted the line "SDLMIXER_VENDORED" because on Unix platforms it is already false.
