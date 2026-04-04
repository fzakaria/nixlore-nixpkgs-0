From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: unbreak on darwin
Date: Sat, 04 Apr 2026 15:05:34 +0000
Message-ID: <506652.rc3035678529@nixpkgs.nixlore.dev>
In-Reply-To: <506652.patch.a5fba1777467@nixpkgs.nixlore.dev>
References: <506652@nixpkgs.nixlore.dev> <506652.patch.a5fba1777467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506652#discussion_r3035678529
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -45,9 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
>      (yarn-berry.yarnBerryConfigHook.override { inherit nodejs; })
>      (python3.withPackages (ps: [ ps.setuptools ])) # Used by node-gyp
>      makeWrapper
> +    patchelf

There were some warnings about `patchelf: command not found` in the build log, so I decided to add it too
