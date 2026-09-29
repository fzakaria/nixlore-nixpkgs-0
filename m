From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sockseek: init at 3.0.5
Date: Tue, 29 Sep 2026 11:04:40 +0000
Message-ID: <567985.rc4132671144@nixpkgs.nixlore.dev>
In-Reply-To: <567985.rc4127811308@nixpkgs.nixlore.dev>
References: <567985@nixpkgs.nixlore.dev> <567985.rc4127811308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567985#discussion_r4132671144
X-GitHub-Login: KFearsoff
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

Yeah, it's for `libstdc++`. We unfortunately have no idea on which is better here, but we don't mind changing it to `(lib.getLib stdenv.cc.cc)` if that makes sense
