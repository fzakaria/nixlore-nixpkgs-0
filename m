From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umami: 2.19.0 -> 3.0.0
Date: Sun, 09 Nov 2025 22:14:32 +0000
Message-ID: <459931.rc2508357927@nixpkgs.nixlore.dev>
In-Reply-To: <459931.patch.729edfdd414d@nixpkgs.nixlore.dev>
References: <459931@nixpkgs.nixlore.dev> <459931.patch.729edfdd414d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459931#discussion_r2508357927
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/umami.nix b/nixos/modules/services/web-apps/umami.nix
> @@ -239,6 +214,10 @@ in
>            -> cfg.settings.DATABASE_URL == "postgresql://umami@localhost/umami?host=/run/postgresql";
>          message = "The option config.services.umami.createPostgresqlDatabase is enabled, but config.services.umami.settings.DATABASE_URL has been modified.";
>        }
> +      {
> +        assertion = cfg.settings.DATABASE_TYPE or null != "mysql";

Should this be more explicit, e.g.:

```suggestion
        assertion = lib.elem (cfg.settings.DATABASE_TYPE or null) [
          null
          "postgresql"
        ];
```
