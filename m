From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.disallowedReferences: avoid `null` values, really
Date: Fri, 25 Jul 2025 10:41:10 +0000
Message-ID: <428280.rc2230768287@nixpkgs.nixlore.dev>
In-Reply-To: <428280.patch.059cdd0c790a@nixpkgs.nixlore.dev>
References: <428280@nixpkgs.nixlore.dev> <428280.patch.059cdd0c790a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428280#discussion_r2230768287
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -878,8 +878,8 @@ stdenv.mkDerivation (finalAttrs: {
>      lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform)
>        # 'or p' is for manually specified buildPackages as they dont have __spliced
>        (
> -        builtins.map (p: p.__spliced.buildHost or p) (
> -          builtins.filter (p: p != null) finalAttrs.nativeBuildInputs
> +        builtins.filter (p: p != null) (

I was wondering about this. Doesn't `stdenv.mkDerivation` have a strict mode that does something very similar to this check? Do we even still need it at all?
