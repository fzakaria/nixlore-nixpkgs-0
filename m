From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 13:52:43 +0000
Message-ID: <521761.rc3266827716@nixpkgs.nixlore.dev>
In-Reply-To: <521761.rc3266459548@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.rc3266459548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3266827716
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -63,30 +69,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    glslang
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ spirv-cross ]
>    ++ lib.optional gamemodeSupport gamemode;
>  
> +  # Forced to use builtin-sincos because the symbol isn't available otherwise
> +  env.NIX_CFLAGS_COMPILE =
> +    "-D_GNU_SOURCE" + lib.optionalString stdenv.hostPlatform.isDarwin " -Dsincos=__builtin_sincos";

GNU_SOURCE was the other thing I read about that *should* have resolved the errors, it's in there because I assumed it was the simpler fix for Linux. You're saying it's not needed?
