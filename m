From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025 -> 2025-1
Date: Tue, 13 Jan 2026 19:03:28 +0000
Message-ID: <474227.rc2687707114@nixpkgs.nixlore.dev>
In-Reply-To: <474227.rc2683305998@nixpkgs.nixlore.dev>
References: <474227@nixpkgs.nixlore.dev> <474227.rc2683305998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474227#discussion_r2687707114
X-GitHub-Login: jvanbruegge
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

I've added small comments now, but the gist is that there have been issues in the past where proofs did not work on NixOS, so now we pin the exact version that upstream uses
