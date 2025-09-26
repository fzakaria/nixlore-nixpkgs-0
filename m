From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Fri, 26 Sep 2025 17:51:45 +0000
Message-ID: <445407.rc2383090466@nixpkgs.nixlore.dev>
In-Reply-To: <445407.patch.8dfe5d494eb0@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.patch.8dfe5d494eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2383090466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
> @@ -4,20 +4,22 @@
> [...]
>    writeShellScriptBin,
>    withCmd ? false,
>  }:
> -rustPlatform.buildRustPackage rec {
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "kanata";
>    version = "1.9.0";
> +  darwinDriverVersion = "5.0.0"; # needs to be updated if karabiner-driverkit changes

I think this will right now be passed as an env and a change would trigger a rebuild. We should probably move it into a let in.
