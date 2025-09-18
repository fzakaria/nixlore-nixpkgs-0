From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaporizer2: init at 3.5.0-unstable-2024-09-14
Date: Thu, 18 Sep 2025 15:26:44 +0000
Message-ID: <442953.rc2359893983@nixpkgs.nixlore.dev>
In-Reply-To: <442953.patch.2d31447b2525@nixpkgs.nixlore.dev>
References: <442953@nixpkgs.nixlore.dev> <442953.patch.2d31447b2525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442953#discussion_r2359893983
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaporizer2/package.nix b/pkgs/by-name/va/vaporizer2/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    libXinerama
> +    libXrandr
> +    libjack2
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "USE_SYSTEM_JUCE" "ON")
> +    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")

1. Use `cmakeBuildType` for settings this.
2. It should default to `"Release"`, so this should already be getting set to this same value.

https://github.com/NixOS/nixpkgs/blob/73dfe087eeb750197fc539ee5c6aec5007b8825e/pkgs/by-name/cm/cmake/setup-hook.sh#L108-L109

```suggestion
```
