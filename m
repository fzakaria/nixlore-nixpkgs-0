From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsduck: 3.40-4165 -> 3.44-4676; build fixes
Date: Mon, 06 Apr 2026 15:44:03 +0000
Message-ID: <454832.rc3040280769@nixpkgs.nixlore.dev>
In-Reply-To: <454832.patch.e9ec3092c1cb@nixpkgs.nixlore.dev>
References: <454832@nixpkgs.nixlore.dev> <454832.patch.e9ec3092c1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454832#discussion_r3040280769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
> @@ -69,8 +70,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  # remove tests which break the sandbox
> -  patches = [ ./tests.patch ];
> +  # Prevent promoted compiler warnings from breaking the build,
> +  # when the compiler introduces new warnings.
> +  # We are packaging release tags, not building and debugging:
> +  # if the maintainer has chosen to release it, our job is just to build it.
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error" ];

I think it would be cleaner to just patch those out of the source https://github.com/search?q=repo%3Atsduck%2Ftsduck%20Werror&type=code
