From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] automatic-ripping-machine: init at 2.17.4
Date: Tue, 19 Aug 2025 11:18:54 +0000
Message-ID: <427952.rc2284933412@nixpkgs.nixlore.dev>
In-Reply-To: <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev> <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952#discussion_r2284933412
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/automatic-ripping-machine.nix b/nixos/modules/services/misc/automatic-ripping-machine.nix
> @@ -0,0 +1,139 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.arm;
> +  # Python interpreter with all required Python packages for ARM
> +  pythonEnv = pkgs.python3.withPackages (

This should IMO be part of the package itself. I am not experienced with ARM, but it seems that the `runui` script is basically the entrypoint of the app, and everything is done from there. Should not be hard to package that.

This has the benefit of being able to roughly `nix-shell -p arm --run arm`, without being forced to use the NixOS module. Although of course then the user still needs to set the proper configs, hardware permissions, etc.
