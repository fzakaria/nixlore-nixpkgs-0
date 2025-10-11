From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] karabiner-elements: fix notarization for drivers, karabiner-dk: init at 6.2.0, kanata: Fix darwin drivers based on karabiner-elements, haskellPackages.kmonad: add output for darwinDriver
Date: Sat, 11 Oct 2025 09:12:19 +0000
Message-ID: <445407.rc2422642369@nixpkgs.nixlore.dev>
In-Reply-To: <445407.patch.8dfe5d494eb0@nixpkgs.nixlore.dev>
References: <445407@nixpkgs.nixlore.dev> <445407.patch.8dfe5d494eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445407#discussion_r2422642369
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
> @@ -46,15 +51,39 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    passthru = {
> -    updateScript = nix-update-script { };
> +    darwinDriverVersion = "5.0.0"; # needs to be updated if karabiner-driverkit changes
> +    updateScript = writeShellScript "update-script-kanata" (

Please use `writeShellApplication` here instead.
