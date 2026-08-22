From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: cleanup and properly fix vscodium
Date: Sat, 22 Aug 2026 19:47:38 +0000
Message-ID: <549004.rc3836867306@nixpkgs.nixlore.dev>
In-Reply-To: <549004.patch.f4f1ad169299@nixpkgs.nixlore.dev>
References: <549004@nixpkgs.nixlore.dev> <549004.patch.f4f1ad169299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549004#discussion_r3836867306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -252,6 +274,9 @@ stdenv.mkDerivation (finalAttrs: {
>      done
>      rm -rf contrib/*/src
>  
> +    sed -i 's,contrib/vscodium-1.105.17075,${vscodium-settings},' etc/components

Please us substituteInPlace --replace-fail
