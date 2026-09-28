From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sockseek: init at 3.0.5
Date: Mon, 28 Sep 2026 22:56:25 +0000
Message-ID: <567985.rc4127811308@nixpkgs.nixlore.dev>
In-Reply-To: <567985.patch.8d8f6400a4cf@nixpkgs.nixlore.dev>
References: <567985@nixpkgs.nixlore.dev> <567985.patch.8d8f6400a4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567985#discussion_r4127811308
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sockseek/package.nix b/pkgs/by-name/so/sockseek/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "Sockseek.Cli/Sockseek.Cli.csproj"
> +  ];
> +  nugetDeps = ./deps.json;
> +  runtimeDeps = [
> +    icu
> +    libgcc
> +    openssl
> +    gccNGPackages.libstdcxx

Is this for libstdc++.so?  If so, I wonder if using `(lib.getLib stdenv.cc.cc)` would work, because it would probably be more portable.
