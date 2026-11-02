From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/podman: use stable path for catatonit
Date: Mon, 02 Nov 2026 14:08:20 +0000
Message-ID: <579651.rc4443353231@nixpkgs.nixlore.dev>
In-Reply-To: <579651.rc4443127684@nixpkgs.nixlore.dev>
References: <579651@nixpkgs.nixlore.dev> <579651.rc4443127684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579651#discussion_r4443353231
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -254,7 +254,11 @@ in
>          ''
>        ];
>  
> -      environment.systemPackages = [ cfg.package ] ++ lib.optional cfg.dockerCompat dockerCompat;
> +      environment = {
> +        systemPackages = [ cfg.package ] ++ lib.optional cfg.dockerCompat dockerCompat;
> +        # To provide helper binaries (e.g. catatonit) with stable paths.
> +        pathsToLink = [ "/libexec/podman" ];

Sounds fair!
