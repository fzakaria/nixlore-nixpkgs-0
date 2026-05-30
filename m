From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 16:17:28 +0000
Message-ID: <461881.rc3328990700@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3328990700
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    kdePackages.qt6ct
> +    zlib
> +
> +    tomlplusplus
> +    ghc_filesystem
> +    kdePackages.extra-cmake-modules
> +  ]
> +  ++ lib.optional gamemodeSupport gamemode;

`qtwayland` and `qt6ct` are Linux-only (`badPlatforms = darwin`) — gate them so darwin can eval.

```suggestion
  buildInputs = [
    kdePackages.qtbase
    kdePackages.quazip
    kdePackages.qtcharts
    kdePackages.qt5compat
    zlib

    tomlplusplus
    ghc_filesystem
    kdePackages.extra-cmake-modules
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    # wayland + Qt platform-theme integration are Linux-only
    kdePackages.qtwayland
    kdePackages.qt6ct
  ]
  ++ lib.optional gamemodeSupport gamemode;
```
