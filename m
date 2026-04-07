From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: 2.9.0 -> 3.0.0
Date: Tue, 07 Apr 2026 13:33:05 +0000
Message-ID: <507550.rc3045336825@nixpkgs.nixlore.dev>
In-Reply-To: <507550.patch.1b61c5b3b9ed@nixpkgs.nixlore.dev>
References: <507550@nixpkgs.nixlore.dev> <507550.patch.1b61c5b3b9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507550#discussion_r3045336825
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -83,12 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir -p $out/lib/node_modules/draupnir
>      mkdir $out/bin
>      # Install outputs
> -    mv ./lib ./version.txt ./node_modules ./package.json $out/lib/node_modules/draupnir
> +    mv ./node_modules ./packages ./apps/draupnir/dist ./apps/draupnir/version.txt ./apps/draupnir/package.json $out/lib/node_modules/draupnir
> +    # Fix dangling symlink pointing to relative path ../apps/draupnir
> +    ln --symbolic --force $out/lib/node_modules/@the-draupnir-project/monorepo/apps/draupnir $out/lib/node_modules/draupnir/node_modules/draupnir

Where does the dangling symlink even come from...?
