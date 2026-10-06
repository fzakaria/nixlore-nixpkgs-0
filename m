From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Tue, 06 Oct 2026 00:31:08 +0000
Message-ID: <570679.rc4190298393@nixpkgs.nixlore.dev>
In-Reply-To: <570679.patch.40abf336ba85@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.patch.40abf336ba85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4190298393
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -526,8 +528,8 @@ in
>            serviceConfig = {
>              Type = "oneshot";
>              RemainAfterExit = true;
> -            User = cfg.user;
> -            Group = config.users.users.${cfg.user}.group;
> +            User = defaultServiceConfig.User;

This could technically be `cfg.user`/`cfg.group`, I chose `defaultServiceConfig.*` since that approach is used elsewhere in the module
