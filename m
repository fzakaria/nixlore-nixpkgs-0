From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove xcbuild build time dependency, part 2
Date: Sun, 26 Apr 2026 11:15:26 +0000
Message-ID: <513342.rc3143390183@nixpkgs.nixlore.dev>
In-Reply-To: <513342.rc3143266954@nixpkgs.nixlore.dev>
References: <513342@nixpkgs.nixlore.dev> <513342.rc3143266954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513342#discussion_r3143390183
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
> @@ -72,6 +72,11 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>    };
>  
> +  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
> +    substituteInPlace CMake/DolphinInjectVersionInfo.cmake \
> +      --replace-fail "/usr/libexec/PlistBuddy" "${lib.getExe' re-plistbuddy "PListBuddy"}"

`PList` with a capital was a typo, but since mac is case-insensitive it passed anyway :(

And I get now what you meant with the buildPackages. I'll make leave it without a path in the substitution and as a nativeBuildInput.
