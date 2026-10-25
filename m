From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 20:59:44 +0000
Message-ID: <578828.rc4372393647@nixpkgs.nixlore.dev>
In-Reply-To: <578828.patch.6e9963290cec@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev> <578828.patch.6e9963290cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#discussion_r4372393647
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fusepy/default.nix b/pkgs/development/python-modules/fusepy/default.nix
> @@ -20,8 +20,8 @@ buildPythonPackage (finalAttrs: {
>    # On macOS, users are expected to install macFUSE. This means fusepy should
>    # be able to find libfuse in /usr/local/lib.
>    patchPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> -    substituteInPlace fuse.py --replace \
> -      "find_library('fuse')" "'${lib.getLib pkgs.fuse}/lib/libfuse.so'"
> +    substituteInPlace fuse.py --replace-fail \
> +      "find_library('fuse')" "'${lib.getLib pkgs.fuse3}/lib/libfuse3.so'"

urgs, calling `pkgs` here is super ugly, doesn't this turbo-explode on splicing? And fuse -> fuse3 as a simple replace is unexpected, but i didn't dig.
