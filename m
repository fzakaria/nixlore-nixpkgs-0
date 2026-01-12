From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025 -> 2025-1
Date: Mon, 12 Jan 2026 17:56:16 +0000
Message-ID: <474227.rc2683305998@nixpkgs.nixlore.dev>
In-Reply-To: <474227.patch.82fdfb5692c1@nixpkgs.nixlore.dev>
References: <474227@nixpkgs.nixlore.dev> <474227.patch.82fdfb5692c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474227#discussion_r2683305998
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -21,13 +22,39 @@
> [...]
> +      "--enable-intinf-as-int"
> +      "--with-gmp"
> +      "--disable-shared"
> +    ];
> +    buildFlags = [ "compiler" ];
> +  };
> +
> +  vampire' = (vampire.override { stdenv = gcc14Stdenv; }).overrideAttrs (_: {

What's the reason for pinning this to 4.8? It builds without any overrides using 5.0. A short comment would be nice if it's required for e.g. some runtime functionality or because we want to stick to upstream.
