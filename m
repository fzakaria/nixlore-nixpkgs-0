From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Sat, 25 Apr 2026 21:11:36 +0000
Message-ID: <489889.rc3142574569@nixpkgs.nixlore.dev>
In-Reply-To: <489889.patch.1d1e96211ed2@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev> <489889.patch.1d1e96211ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#discussion_r3142574569
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -165,7 +129,15 @@ in
> [...]
> +        staticModules = [
> +          { _module.args.docPrefix = "https://nixos.org/manual/nixpkgs/unstable/"; }
> +          ../../../pkgs/top-level/config.nix
> +        ];
> +      };
> +      # Returns pkgs.config instead of nixpkgs.config
> +      # This shadows the deferredModule to make it look like a submodule
> +      apply = _: finalPkgs.config;

❤️
