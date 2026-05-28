From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Thu, 28 May 2026 05:53:50 +0000
Message-ID: <461881.rc3315635846@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3293498957@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3293498957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3315635846
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +let
> +  libnbtplusplus = fetchFromGitHub {
> +    owner = "PolyMC";
> +    repo = "libnbtplusplus";
> +    rev = "2203af7eeb48c45398139b583615134efd8d407f";
> +    hash = "sha256-TvVOjkUobYJD9itQYueELJX3wmecvEdCbJ0FinW2mL4=";
> +  };

What do you think about setting libnbt++ as an input like so?

```
{
  stdenv,
  fetchFromGitHub,
  lib,
  cmake,
  ninja,
  jdk8,
  gamemode,
  zlib,
  file,
  kdePackages,
  tomlplusplus,
  ghc_filesystem,
  msaClientID ? null,
  msaRequired ? true,
  gamemodeSupport ? stdenv.isLinux,
  enableLTO ? false,
  libnbtplusplus ? (fetchFromGitHub {
    owner = "PolyMC";
    repo = "libnbtplusplus";
    rev = "2203af7eeb48c45398139b583615134efd8d407f";
    hash = "sha256-TvVOjkUobYJD9itQYueELJX3wmecvEdCbJ0FinW2mL4=";
  })
  ,
}:
```
