From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Mon, 24 Aug 2026 20:23:24 +0000
Message-ID: <552662.rc3847168362@nixpkgs.nixlore.dev>
In-Reply-To: <552662.rc3846513834@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.rc3846513834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3847168362
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -38,15 +37,14 @@ let
> [...]
> +  mirrorsListFile =
> +    let
> +      toBashArrayValues = concatMapStringsSep " " (m: "'${m}'");
> +      toBashArrays = concatMapAttrsStringSep "\n" (
> +        mirrorName: mirrorUrls: "${mirrorName}=(${toBashArrayValues mirrorUrls})"
> +      );
> +    in
> +    builtins.toFile "mirrors-list" (toBashArrays mirrors);

Ah, neat, I knew of `escapeShellArg(s)` but that didn't help much here. But `toShellVars` is good to know about!

Re-testing...
