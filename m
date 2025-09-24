From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Wed, 24 Sep 2025 16:57:41 +0000
Message-ID: <444470.rc2376436951@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2376107238@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2376107238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2376436951
X-GitHub-Login: corngood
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

It's coupled to the patch, because the patch is needed to disable their strict autoconf version check.

I could split the patch, but we currently don't need to autoreconf without the patch.  This may change when we get cygwin hosted builds working.
