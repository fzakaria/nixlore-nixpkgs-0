From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: unbreak on darwin
Date: Tue, 07 Apr 2026 18:20:05 +0000
Message-ID: <506652.rc3047040943@nixpkgs.nixlore.dev>
In-Reply-To: <506652.rc3035678529@nixpkgs.nixlore.dev>
References: <506652@nixpkgs.nixlore.dev> <506652.rc3035678529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506652#discussion_r3047040943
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

I think the wrong elf type is because of the sqlite.o. Patchelf can only patch executables or dynamic libraries. The second round of errors is due to [this](https://github.com/NixOS/nixpkgs/issues/334969) issue. So it should be fixed there to not call patchelf on darwin. Seems to be an open problem that no one bothered to fix so far.
