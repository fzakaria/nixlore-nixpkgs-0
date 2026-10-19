From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Mon, 19 Oct 2026 22:28:53 +0000
Message-ID: <571418.rc4319519691@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4319519691
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  patchelf,
> +  makeWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  versionCheckHook,
> +  craft-fonts,

You're going to hate me 😆 

As per https://github.com/storytold/photocraft/blob/v0.10.0/.github/workflows/release.yml#L27

we currently need to vendor a specific, prior version of craft-fonts:

```nix
  craft-fonts = fetchFromGitHub {
    owner = "storytold";
    repo = "craft-fonts";
    rev = "abb83316d96aa59c1cf64784289e378fe9fa5695";
    hash = "sha256-e+6HpOYoAFTh6mNfGBBw2njnBzcE8W8+Jybv1+dKOCA=";
  };
```

Reference it with `finalAttrs.craft-fonts`

this also applies to designcraft: https://github.com/storytold/designcraft/blob/v0.9.0/.github/workflows/release.yml and filmcraft https://github.com/storytold/filmcraft/blob/v0.9.0/.github/workflows/release.yml
