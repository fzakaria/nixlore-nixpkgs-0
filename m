From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: 8.4.1.25072401 -> 8.5.2.26010301-unstable-2026-03-27; add ulysseszhan as maintainer
Date: Sun, 05 Apr 2026 19:10:38 +0000
Message-ID: <504002.rc3037239149@nixpkgs.nixlore.dev>
In-Reply-To: <504002.rc3036705042@nixpkgs.nixlore.dev>
References: <504002@nixpkgs.nixlore.dev> <504002.rc3036705042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504002#discussion_r3037239149
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -1,45 +1,108 @@
> [...]
>  }:
>  
> +# technically we can support cross-compilation by first compiling a renpy for the build platform besides a renpy for the host platform
> +# and we can use the former to compile the rpy{,m} files but install the latter to $out
> +# but let's not bother
> +assert lib.assertMsg (
> +  stdenv.hostPlatform == stdenv.buildPlatform
> +) "Ren'Py cannot be cross-compiled because it needs to run itself during the build phase.";

We need to temporarily apply the patch `temp-compile-modules.patch`, so we will have to copy `buildPackages.renpy` to a writable temp dir. This is a fairly complicated thing to do so that I need some testing after I implement that, but I do not have the devices on different platforms to test cross compiling.
