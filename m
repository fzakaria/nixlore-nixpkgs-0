From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kilocode-cli: 0.18.0 -> 0.25.1
Date: Tue, 20 Jan 2026 10:38:46 +0000
Message-ID: <480657.rc2707769263@nixpkgs.nixlore.dev>
In-Reply-To: <480657.patch.7f9f9be2c0d3@nixpkgs.nixlore.dev>
References: <480657@nixpkgs.nixlore.dev> <480657.patch.7f9f9be2c0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480657#discussion_r2707769263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kilocode-cli/package.nix b/pkgs/by-name/ki/kilocode-cli/package.nix
> @@ -50,8 +64,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> +    mkdir -p ./cli/.dist/
> +    for file in ./cli/*.dist.*; do
> +      [ -f "$file" ] || continue
> +      cp "$file" "./cli/.dist/$(basename "$file" | sed 's/\.dist\././')"
> +    done

Can we maybe use find to only find the types we want?
