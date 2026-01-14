From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencore: init at 1.0.6
Date: Wed, 14 Jan 2026 17:01:24 +0000
Message-ID: <479419.rc2691289619@nixpkgs.nixlore.dev>
In-Reply-To: <479419.rc2685374203@nixpkgs.nixlore.dev>
References: <479419@nixpkgs.nixlore.dev> <479419.rc2685374203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479419#discussion_r2691289619
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencore/package.nix b/pkgs/by-name/op/opencore/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +    cd OpenCorePkg
> +
> +    export OFFLINE_MODE=1
> +    export NIX_CFLAGS_COMPILE="-std=gnu11 -Wno-error=maybe-uninitialized -Wno-error=stringop-overflow -Wno-error=format $NIX_CFLAGS_COMPILE"
> +    export TOOLCHAINS=GCC
> +    export ARCHS=${targetArch}
> +    export TARGETS=${buildTarget}

I don't think they are set by stdenv, I remember having to explicitly set them. But I will check.

I presumed they are one off env vars which are depended on by the build script.
