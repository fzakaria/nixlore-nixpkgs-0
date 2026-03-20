From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: don't include `builtinDeps` as a bash variable
Date: Fri, 20 Mar 2026 11:17:03 +0000
Message-ID: <501131.rc2965212050@nixpkgs.nixlore.dev>
In-Reply-To: <501131.patch.2a729c6f81bc@nixpkgs.nixlore.dev>
References: <501131@nixpkgs.nixlore.dev> <501131.patch.2a729c6f81bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501131#discussion_r2965212050
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
> @@ -373,7 +374,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals (lib.versionAtLeast version "2.95") [
>      "--${
>        if stdenv.hostPlatform != stdenv.buildPlatform then "cross" else "native"
> -    }-file=${mesonCrossFile finalAttrs.builtinDeps}"
> +    }-file=${mesonCrossFile (builtinDeps finalAttrs)}"

Why not put it in `passthru` instead of making it a function?
