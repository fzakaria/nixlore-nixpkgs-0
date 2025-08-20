From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Wed, 20 Aug 2025 12:49:16 +0000
Message-ID: <434360.rc2288061794@nixpkgs.nixlore.dev>
In-Reply-To: <434360.patch.1ddbbb16715d@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev> <434360.patch.1ddbbb16715d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2288061794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
> @@ -16,9 +16,11 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    rev = "refs/namespaces/z6MkireRatUThvd3qzfKht1S44wpm4FEWSSa4PRMTSQZ3voM/refs/tags/v${version}";
> +  src = fetchFromRadicle {
> +    seed = "seed.radicle.xyz";
> +    repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
> +    node = "z6MkireRatUThvd3qzfKht1S44wpm4FEWSSa4PRMTSQZ3voM";
> +    tag = "v${version}";
>      hash = "sha256-9rJH4ECqOJ9wnYxCbEFHXo3PlhbPdeOnF+Pf1MzX25c=";
>      sparseCheckout = [ "radicle-httpd" ];

sparseCheckout changes the hash, right? Then I would recommend writing the hash last to make that obvious.
