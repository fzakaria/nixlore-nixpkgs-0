From: "zhouringer" <zhouringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/cloud-images: add configFile hooks
Date: Mon, 06 Jul 2026 17:56:15 +0000
Message-ID: <534637.rc3531032688@nixpkgs.nixlore.dev>
In-Reply-To: <534637.patch.164ff1362ac6@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev> <534637.patch.164ff1362ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637#discussion_r3531032688
X-GitHub-Login: zhouringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -82,18 +104,7 @@ in
> [...]
> -          ''}
> -          ${optionalString config.ec2.zfs.enable ''
> -            ec2.zfs.enable = true;
> -            networking.hostId = "${config.networking.hostId}";
> -          ''}
> -        }
> -      '';
> +      configFile = if cfg.configFile == null then defaultConfigFile else cfg.configFile;

```suggestion
      configFile = cfg.configFile;
```
