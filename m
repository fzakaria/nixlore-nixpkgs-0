From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 23:03:31 +0000
Message-ID: <578828.rc4372857284@nixpkgs.nixlore.dev>
In-Reply-To: <578828.rc4372393647@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev> <578828.rc4372393647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#discussion_r4372857284
X-GitHub-Login: mweinelt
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

No idea, but I didn't make it worse.
