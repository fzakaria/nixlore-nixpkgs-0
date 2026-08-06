From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olsak-grid: init
Date: Thu, 06 Aug 2026 06:19:51 +0000
Message-ID: <549695.rc3726364607@nixpkgs.nixlore.dev>
In-Reply-To: <549695.rc3726211726@nixpkgs.nixlore.dev>
References: <549695@nixpkgs.nixlore.dev> <549695.rc3726211726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549695#discussion_r3726364607
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olsak-grid/package.nix b/pkgs/by-name/ol/olsak-grid/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +    cc grid.c -o grid -fno-builtin-logf -std=c89
> +    runHook postBuild
> +  '';
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out/bin/"

AFAIK `install -D` requires GNU coreutils. Is it guaranteed that the coreutils provided by `stdenv` are GNU?
