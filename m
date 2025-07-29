From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owl-lisp: Use dash for tests
Date: Tue, 29 Jul 2025 07:38:07 +0000
Message-ID: <429029.rc2238835398@nixpkgs.nixlore.dev>
In-Reply-To: <429029.patch.95632ac02fdd@nixpkgs.nixlore.dev>
References: <429029@nixpkgs.nixlore.dev> <429029.patch.95632ac02fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429029#discussion_r2238835398
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owl-lisp/package.nix b/pkgs/by-name/ow/owl-lisp/package.nix
> @@ -16,7 +17,17 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [
> +    which
> +    dash
> +  ];
> +
> +  # Tests fail with bash, replacing with dash seems to work around it
> +  # FIXME: Why?
> +  prePatch = ''

We generally do this in `postPatch` instead as it is harder to get 3rd party/upstream patches to apply directly if we have been mucking around with the sources before they are applied.

I know there aren't any `patches` here but it's more about keeping the pattern.
