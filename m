From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpewebkit: init at 2.50.6
Date: Thu, 19 Mar 2026 16:05:08 +0000
Message-ID: <495988.rc2961095981@nixpkgs.nixlore.dev>
In-Reply-To: <495988.r3976231299@nixpkgs.nixlore.dev>
References: <495988@nixpkgs.nixlore.dev> <495988.r3976231299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495988#discussion_r2961095981
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  lib,
> +}:
> +stdenv.mkDerivation {
> +  name = "wpewebkit";
> +  src = fetchurl {
> +    url = "https://wpewebkit.org/releases/wpewebkit-2.50.6.tar.xz";
> +    sha256 = "sha256-iGT9P2EWNw11Ql+bHvpI6xiMz0LJKunoqvLdUfnyfe8=";
> +  };

- use `pname`+`version` instead of `name`
- reflect version in fetchurl src
- `sha256` -> `hash`
- use finalAttrs:
  - #315337 


```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "wpewebkit";
  version = "2.50.6";

  src = fetchurl {
    url = "https://wpewebkit.org/releases/wpewebkit-${finalAttrs.version}.tar.xz";
    hash = "sha256-iGT9P2EWNw11Ql+bHvpI6xiMz0LJKunoqvLdUfnyfe8=";
  };
```
