From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaskalono: fix build by supplying zstd
Date: Wed, 11 Nov 2026 12:48:47 +0000
Message-ID: <586359.rc4538055075@nixpkgs.nixlore.dev>
In-Reply-To: <586359.rc4531833733@nixpkgs.nixlore.dev>
References: <586359@nixpkgs.nixlore.dev> <586359.rc4531833733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586359#discussion_r4538055075
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyaskalono/default.nix b/pkgs/development/python-modules/pyaskalono/default.nix
> @@ -27,6 +29,11 @@ buildPythonPackage rec {
>    nativeBuildInputs = [
>      rustPlatform.cargoSetupHook
>      rustPlatform.maturinBuildHook
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    pkgsHostTarget.zstd

Honestly I just copied it somewhere, dotlambda's suggestion seems to make more sense.
