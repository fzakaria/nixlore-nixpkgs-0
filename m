From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Fri, 26 Sep 2025 09:19:20 +0000
Message-ID: <445935.rc2381572969@nixpkgs.nixlore.dev>
In-Reply-To: <445935.patch.a60f412cc6d8@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev> <445935.patch.a60f412cc6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#discussion_r2381572969
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdscript-formatter/package.nix b/pkgs/by-name/gd/gdscript-formatter/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

You should use `finalAttrs` since it's better for overriding the package (see [comparison](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370))


```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```

Don't forget to make the necessary changes across the whole file, as well.
