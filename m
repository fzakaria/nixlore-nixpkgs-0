From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 14:40:18 +0000
Message-ID: <444470.rc2379404999@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378794697@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378794697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2379404999
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    popd
> +    mkdir "../build"
> +    cd "../build"
> +    configureScript="../$sourceRoot/configure"
> +  '';
> +
> +  env.CFLAGS_FOR_TARGET = toString [
> +    "-Wl,-L${lib.getLib w32api}${w32api.libdir or "/lib/w32api"}"

This package is libc, so it's built with stdenvNoLibc, which currently doesn't have w32api.  I'm not sure about the implications of adding it there (currently it finds w32api via libc).  I might give it a try.
