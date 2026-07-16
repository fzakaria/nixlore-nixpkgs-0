From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: After/Want network-online.target
Date: Thu, 16 Jul 2026 16:19:47 +0000
Message-ID: <541061.rc3597153228@nixpkgs.nixlore.dev>
In-Reply-To: <541061.patch.a4805bc6c937@nixpkgs.nixlore.dev>
References: <541061@nixpkgs.nixlore.dev> <541061.patch.a4805bc6c937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541061#discussion_r3597153228
X-GitHub-Login: hmenke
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

`network-online.target` itself already has `After=network.target`, so I think this is redundant.
```suggestion
      after = [ "network-online.target" ];
```
