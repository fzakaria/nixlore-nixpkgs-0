From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 28 Dec 2025 21:52:20 +0000
Message-ID: <453557.rc2649950105@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc2649944766@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc2649944766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r2649950105
X-GitHub-Login: GrimmTheShrimp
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

That is a valid point. I briefly poked the whole pam mess, but it needs a lot of rework. Cleaning this up is definitely something we should do, and making that as little pain as possible is a good idea. Will do.
