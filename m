From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] warpgate 0.18.0 -> 0.21.1
Date: Mon, 06 Apr 2026 07:58:01 +0000
Message-ID: <497606.rc3038477517@nixpkgs.nixlore.dev>
In-Reply-To: <497606.patch.572c4a1df231@nixpkgs.nixlore.dev>
References: <497606@nixpkgs.nixlore.dev> <497606.patch.572c4a1df231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497606#discussion_r3038477517
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
> @@ -372,6 +401,10 @@ in
>            assertion = !((cfg.databaseUrlFile == null) && (cfg.settings.database_url == null));
>            message = "Either databaseUrlFile or settings.database_url must be set; Set the other to null.";
>          }
> +        {
> +          assertion = !(lib.hasAttr "config_provider" cfg.settings);
> +          message = "`service.warpgate.setting.config_provider` is a legacy option that has been removed since 0.14.0. Please do not this option.";

Otherwise LGTM
```suggestion
          message = "`services.warpgate.setting.config_provider` is a legacy option that has been removed since 0.14.0. Please do not set this option.";
```
