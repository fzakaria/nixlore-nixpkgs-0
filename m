From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fvwm3: 1.1.0 -> 1.1.5
Date: Sun, 22 Nov 2026 11:01:20 +0000
Message-ID: <591476.rc4657814420@nixpkgs.nixlore.dev>
In-Reply-To: <591476.patch.22a33c6ae2db@nixpkgs.nixlore.dev>
References: <591476@nixpkgs.nixlore.dev> <591476.patch.22a33c6ae2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591476#discussion_r4657814420
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
> @@ -58,29 +70,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    pythonPath = [
>      python3Packages.pyxdg
>    ];
>  
> -  configureFlags = [
> -    (lib.enableFeature true "mandoc")
> +  # There is script named `build` in project root, so rename build dir to avoid conflict.
> +  mesonBuildDir = finalAttrs.pname;

pname is a weird value to reuse for this, how about

```suggestion
  mesonBuildDir = "meson-build-dir";
```
