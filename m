From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.cabal2nix-unstable: override with unstable dependencies
Date: Mon, 01 Sep 2025 11:43:51 +0000
Message-ID: <438290.rc2313727750@nixpkgs.nixlore.dev>
In-Reply-To: <438290.patch.631661e66cb0@nixpkgs.nixlore.dev>
References: <438290@nixpkgs.nixlore.dev> <438290.patch.631661e66cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438290#discussion_r2313727750
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -348,7 +348,7 @@ self: super:
>            postInstall = ''
>              remove-references-to -t ${self.hpack} "$out/bin/cabal2nix"
>              # Note: The `data` output is needed at runtime.
> -            remove-references-to -t ${self.distribution-nixpkgs.out} "$out/bin/hackage2nix"
> +            remove-references-to -t ${self.distribution-nixpkgs-unstable.out} "$out/bin/hackage2nix"

This will break cabal2nix, won’t it?
