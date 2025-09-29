From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Mon, 29 Sep 2025 10:38:29 +0000
Message-ID: <445407.rc2387482157@nixpkgs.nixlore.dev>
In-Reply-To: <445407.patch.308a224f9c1e@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.patch.308a224f9c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2387482157
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1801,7 +1801,12 @@ builtins.intersectAttrs super {
>    kmonad = lib.pipe super.kmonad [
>      enableSeparateBinOutput
>      (overrideCabal (drv: {
> -      passthru = lib.recursiveUpdate drv.passthru or { } { tests.nixos = pkgs.nixosTests.kmonad; };
> +      passthru = lib.recursiveUpdate drv.passthru or { } {
> +        darwinDriver = pkgs.karabiner-dk.override {

What is this for?
