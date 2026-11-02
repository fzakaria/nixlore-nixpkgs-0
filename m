From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/podman: use stable path for catatonit
Date: Mon, 02 Nov 2026 14:06:48 +0000
Message-ID: <579651.rc4443337246@nixpkgs.nixlore.dev>
In-Reply-To: <579651.rc4443127684@nixpkgs.nixlore.dev>
References: <579651@nixpkgs.nixlore.dev> <579651.rc4443127684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579651#discussion_r4443337246
X-GitHub-Login: NyCodeGHG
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

`engine.init_path` is not documented in the upstream manpage.
I feel like this would just be unnecessary complexity for backwards compatibility which is not really worth it.
I also don't expect anyone to actually override init_path ever.

I would be open to add a warning to direct the user to the documented setting.
