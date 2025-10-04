From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripplerx: init at 1.5.18
Date: Sat, 04 Oct 2025 08:47:41 +0000
Message-ID: <442930.rc2403858923@nixpkgs.nixlore.dev>
In-Reply-To: <442930.patch.eb6d0c29a2dd@nixpkgs.nixlore.dev>
References: <442930@nixpkgs.nixlore.dev> <442930.patch.eb6d0c29a2dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442930#discussion_r2403858923
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ripplerx/package.nix b/pkgs/by-name/ri/ripplerx/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    libXcursor
> +    libXext
> +    libXinerama
> +    libXrandr
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "BUILD_STANDALONE" "OFF") # doesn't start

Standalone can be fixed with:

```nix
# JUCE dlopens these at runtime, crashes without them
env.NIX_LDFLAGS = (
  toString [
    "-lX11"
    "-lXext"
    "-lXcursor"
    "-lXinerama"
    "-lXrandr"
  ]
);
```

There are other JUCE-based applications that use this, [Surge-XT](https://github.com/NixOS/nixpkgs/blob/c487bd09d71804b43a811d4e6ef975f9577ec91b/pkgs/by-name/su/surge-XT/package.nix#L58-L67) for example.

If you choose to enable the stanalone version, a [desktop file](https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-makeDesktopItem) would be a nice-to-have. The [logo](https://github.com/tiagolr/ripplerx/blob/master/doc/logo.svg) could probably serve as an icon :)
