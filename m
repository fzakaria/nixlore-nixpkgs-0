From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Fri, 02 Oct 2026 21:04:47 +0000
Message-ID: <566996.rc4169829050@nixpkgs.nixlore.dev>
In-Reply-To: <566996.rc4150182993@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.rc4150182993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4169829050
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +      buildPhase = ''
> +        $CC -shared -fPIC -Wl,-soname,libcapi20.so.3 -o libcapi20.so.3 $src
> +      '';
> +      installPhase = ''
> +        mkdir -p $out/lib
> +        cp libcapi20.so.3 $out/lib/
> +      '';
> +      meta.description = "Stub of the obsolete ISDN CAPI 2.0 library (libcapi20.so.3)";

Added — `license = lib.licenses.mit;` on the stub's `meta`.
