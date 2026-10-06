From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Tue, 06 Oct 2026 11:15:03 +0000
Message-ID: <570679.rc4194580478@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4190283986@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4190283986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4194580478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -66,7 +66,7 @@ let
>      if [[ "$USER" != ${cfg.user} ]]; then
>        ${
>          if config.security.sudo.enable then
> -          "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -E'"
> +          "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -g ${cfg.group} -E'"

It does not, hence I removed it in https://github.com/NixOS/nixpkgs/pull/558154
