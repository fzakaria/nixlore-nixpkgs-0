From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:38:11 +0000
Message-ID: <444470.rc2378796084@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2376107238@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2376107238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378796084
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    autoconf
> +    automake
> +    bison
> +    cocom-tool-set
> +    flex
> +    perl
> +  ]
> +  ++ lib.optional (stdenvNoLibc.hostPlatform != stdenvNoLibc.buildPlatform) autoreconfHook;

So we have to autoreconf separately from all the autotools commands already being run in preConfigure?
