From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 28 Dec 2025 21:39:38 +0000
Message-ID: <453557.rc2649944766@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.ad462fc106b0@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.ad462fc106b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r2649944766
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1639,6 +1640,13 @@ in
> [...]
>      security.pam.package = lib.mkPackageOption pkgs "pam" { };
>  
> +    security.pam.pam_unixModulePath = lib.mkOption {
> +      type = lib.types.pathInStore;
> +      default = "${package}/lib/security/pam_unix.so";
> +      defaultText = "\${config.security.pam.package}/lib/security/pam_unix.so";
> +      description = "The pam_unix module to use in all the default pam services.";
> +    };

What do you think about making this option `internal`? That way, we only have to work around in-tree usages as we refactor the rule stack.
