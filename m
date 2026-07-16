From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: After/Want network-online.target
Date: Thu, 16 Jul 2026 22:07:08 +0000
Message-ID: <541061.rc3599248294@nixpkgs.nixlore.dev>
In-Reply-To: <541061.rc3597153228@nixpkgs.nixlore.dev>
References: <541061@nixpkgs.nixlore.dev> <541061.rc3597153228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541061#discussion_r3599248294
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
> @@ -988,8 +988,12 @@ in
>      systemd.services.nsd = {
>        description = "NSD authoritative only domain name service";
>  
> -      after = [ "network.target" ];
> +      after = [
> +        "network.target"
> +        "network-online.target"
> +      ];

Thanks, fixed.
