From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: unbreak on darwin
Date: Mon, 06 Apr 2026 16:15:21 +0000
Message-ID: <506652.rc3040405012@nixpkgs.nixlore.dev>
In-Reply-To: <506652.rc3035678529@nixpkgs.nixlore.dev>
References: <506652@nixpkgs.nixlore.dev> <506652.rc3035678529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506652#discussion_r3040405012
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -45,9 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
>      (yarn-berry.yarnBerryConfigHook.override { inherit nodejs; })
>      (python3.withPackages (ps: [ ps.setuptools ])) # Used by node-gyp
>      makeWrapper
> +    patchelf

This seems weird? Patchelf on linux is part of stdenv and on darwin it should not be used as darwin executables are not elf. Not sure we should add this here, rather figure out why these messages appear. I assume they appeared on darwin?
