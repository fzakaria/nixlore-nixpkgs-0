From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils-nhlt: init
Date: Sat, 02 Aug 2025 11:35:48 +0000
Message-ID: <429468.rc2249218701@nixpkgs.nixlore.dev>
In-Reply-To: <429468.rc2248503385@nixpkgs.nixlore.dev>
References: <429468@nixpkgs.nixlore.dev> <429468.rc2248503385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429468#discussion_r2249218701
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-utils-nhlt/package.nix b/pkgs/by-name/al/alsa-utils-nhlt/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    # header.
> +    touch nhlt/aconfig.h
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    $CC -o nhlt-dmic-info nhlt/nhlt-dmic-info.c

> One small thing. Add `-g -O2` flags like in the upstream build system.

I couldn’t find those flags in the source tree itself, but they are provided by the generated configure script.
