From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umami: 2.19.0 -> 3.0.0
Date: Sun, 09 Nov 2025 23:39:00 +0000
Message-ID: <459931.rc2508401245@nixpkgs.nixlore.dev>
In-Reply-To: <459931.rc2508357927@nixpkgs.nixlore.dev>
References: <459931@nixpkgs.nixlore.dev> <459931.rc2508357927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459931#discussion_r2508401245
X-GitHub-Login: diogotcorreia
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

This env variable is not read anymore, just wanted to ensure people got some sort of warning for the removed option. `mkRemovedOptionModule` doesn't seem to work because this is a submodule (?)

I think it should be fine to leave as is, as we are just interested in failing eval for people using mysql, but I'm fine with changing to your suggestion if you think it makes sense.
