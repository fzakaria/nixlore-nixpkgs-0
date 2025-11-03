From: "vidhanio" <vidhanio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_1password-gui: apply polkit override to package option
Date: Mon, 03 Nov 2025 21:44:41 +0000
Message-ID: <458205.rc2487935993@nixpkgs.nixlore.dev>
In-Reply-To: <458205.rc2487913003@nixpkgs.nixlore.dev>
References: <458205@nixpkgs.nixlore.dev> <458205.rc2487913003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458205#discussion_r2487935993
X-GitHub-Login: vidhanio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
> @@ -30,31 +30,32 @@ in
> [...]
> +        lib.mkPackageOption pkgs "1Password GUI" {
> +          default = [ "_1password-gui" ];
> +        }
> +        // {
> +          apply =
> +            pkg:
> +            pkg.override {
> +              polkitPolicyOwners = cfg.polkitPolicyOwners;

I was considering this, but it was done like this originally, likely to not have the name of the module option be reliant on the package option.
