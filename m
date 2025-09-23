From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Tue, 23 Sep 2025 06:01:07 +0000
Message-ID: <445407.rc2371244363@nixpkgs.nixlore.dev>
In-Reply-To: <445407.patch.704930cc5754@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.patch.704930cc5754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2371244363
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karabiner-elements/package.nix b/pkgs/by-name/ka/karabiner-elements/package.nix
> @@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    sourceRoot = ".";
>  
> +  dontFixup = true; # notarization breaks if fixup is enabled

How about we follow the build stages and put the between postInstall and meta?
