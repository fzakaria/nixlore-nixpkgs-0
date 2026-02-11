From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: 1.0.4 -> 1.3.1-1, modify module
Date: Wed, 11 Feb 2026 17:23:17 +0000
Message-ID: <478196.rc2794536478@nixpkgs.nixlore.dev>
In-Reply-To: <478196.patch.63866146ae7f@nixpkgs.nixlore.dev>
References: <478196@nixpkgs.nixlore.dev> <478196.patch.63866146ae7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478196#discussion_r2794536478
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -6,23 +6,26 @@
> [...]
> +    package = lib.mkPackageOption pkgs "tetrd" { };
> +  };
>  
>    config = lib.mkIf config.services.tetrd.enable {
>      environment = {
> -      systemPackages = [ pkgs.tetrd ];
> -      etc."resolv.conf".source = "/etc/tetrd/resolv.conf";
> +      systemPackages = [ config.services.tetrd.package ];

```suggestion
      systemPackages = [ cfg.package ];
```
