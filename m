From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 09:57:32 +0000
Message-ID: <589604.rc4627038016@nixpkgs.nixlore.dev>
In-Reply-To: <589604.patch.1d95324e7a5f@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev> <589604.patch.1d95324e7a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#discussion_r4627038016
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -329,10 +329,23 @@ in
>              requires = [ "pelican-setup.service" ];
>              wantedBy = [ "multi-user.target" ];
>  
> +            path = with pkgs; [
> +              php
> +              php.packages.composer

```suggestion
              cfg.phpPackage
              cfg.phpPackage.packages.composer
              yarn-berry
```
You should use the packages from the new phpPackage option.

yarn is called by the plugin service: https://github.com/pelican/panel/blob/defe7f5cd16b4b2a193867ec6c1f28140ddb2991/app/Services/Helpers/PluginService.php#L287

Also, please rebase, you will need to for this suggestion anyways.
