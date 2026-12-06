From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update ghc914 attribute to ghc-9.14.2
Date: Sun, 06 Dec 2026 11:19:59 +0000
Message-ID: <597156.rc4816503401@nixpkgs.nixlore.dev>
In-Reply-To: <597156.rc4816365803@nixpkgs.nixlore.dev>
References: <597156@nixpkgs.nixlore.dev> <597156.rc4816365803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597156#discussion_r4816503401
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -272482,7 +272482,7 @@ self: {
>      }
>    ) { };
>  
> -  ghc-exactprint_1_14_3_0 = callPackage (
> +  ghc-exactprint_1_14_4_0 = callPackage (

Oh. You mean, you are running hackage2nix to re-generate the package set *without* updating to a newer version of Hackage ... so the updated `ghc-exactprint` doesn't show up?

I see. That sucks.

Can we simply solve this by overriding `version` and `sha256` in `configuration-ghc-9.14.x.nix`? That way we can use the latest version without needing it to be in `hackage-packages.nix`?
