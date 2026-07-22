From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Wed, 22 Jul 2026 18:54:49 +0000
Message-ID: <443747.rc3632972825@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc3186387931@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc3186387931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3632972825
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    sed -E -i '/^\s+(chown|chmod)/d' Makefile.in
> +  '';
> +
> +  configureFlags = [
> +    "--prefix=/"
> +    "--gopherroot=/share/gophernicus/gopher"

Does it not autodetect these correctly? It seems to take linux correctly at least.
