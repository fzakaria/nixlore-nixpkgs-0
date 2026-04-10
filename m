From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsduck: 3.40-4165 -> 3.44-4676; build fixes
Date: Fri, 10 Apr 2026 04:41:07 +0000
Message-ID: <454832.rc3062072873@nixpkgs.nixlore.dev>
In-Reply-To: <454832.rc3040280769@nixpkgs.nixlore.dev>
References: <454832@nixpkgs.nixlore.dev> <454832.rc3040280769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454832#discussion_r3062072873
X-GitHub-Login: siriobalmelli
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

fair point, respinning
