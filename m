From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove xcbuild build time dependency, part 2
Date: Sun, 26 Apr 2026 09:21:08 +0000
Message-ID: <513342.rc3143266954@nixpkgs.nixlore.dev>
In-Reply-To: <513342.patch.c7f9da02abdc@nixpkgs.nixlore.dev>
References: <513342@nixpkgs.nixlore.dev> <513342.patch.c7f9da02abdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513342#discussion_r3143266954
X-GitHub-Login: doronbehar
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

OK it is not clear to me this is a build time dependency, but I trust you on that. In principle, it is possible to perform a correct substitution for a build time dependency like this, but you should use the `buildPackages.re-plistbuddy` attribute, and not the plain `re-plistbuddy`, as the latter defaults to the hostPlatform's `re-plistbuddy`. I'd personally keep it implicit and maybe even use:

```
--replace-fail "/usr/libexec/" ""
```

Or at least:

```
--replace-fail "/usr/libexec/PlistBuddy" "PListBuddy"
```

(I noticed there's a `List` v.s `list` mismatch between Nixpkgs' `PListBuddy` executable and their expected command name?)
