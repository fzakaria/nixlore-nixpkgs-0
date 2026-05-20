From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: render default settings in option search, disable sign up per default
Date: Wed, 20 May 2026 09:12:31 +0000
Message-ID: <522041.rc3272649756@nixpkgs.nixlore.dev>
In-Reply-To: <522041.patch.3aca9c4155f5@nixpkgs.nixlore.dev>
References: <522041@nixpkgs.nixlore.dev> <522041.patch.3aca9c4155f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522041#discussion_r3272649756
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -434,7 +458,7 @@ in
>        group = "fossorial";
>        dataDir = "${cfg.dataDir}/config/traefik";
>        staticConfigOptions = {
> -        providers.http = {
> +        providers.http = lib.mkIf finalSettings.flags.enable_integration_api {

```suggestion
        providers.http = {
```
the internal port and integration port are different things :)
