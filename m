From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ownserver: init at 0.7.1
Date: Tue, 09 Dec 2025 00:24:02 +0000
Message-ID: <469114.rc2600609498@nixpkgs.nixlore.dev>
In-Reply-To: <469114.patch.0ae2b458bc5d@nixpkgs.nixlore.dev>
References: <469114@nixpkgs.nixlore.dev> <469114.patch.0ae2b458bc5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469114#discussion_r2600609498
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/ownserver/package.nix b/pkgs/by-name/ow/ownserver/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  openssl,
> +  stdenv,
> +  darwin,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

nit: I think finalAttrs might be preferable to `rec` because for this builder, it allows the individual package to be overridden with `overrideAttrs`

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
