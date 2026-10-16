From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:13:22 +0000
Message-ID: <560431.rc4294523838@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294523838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -108,18 +105,43 @@ in
> [...]
>      assertions = [
>        {
> -        assertion = lib.hasAttr cfg.user config.users.users;
> -        message = "services.moonshine.user refers to undeclared user '${cfg.user}'.";
> +        assertion =
> +          config.users.users.${cfg.user}.isNormalUser || config.users.users.${cfg.user}.isSystemUser;
> +        message = "services.moonshine.user must refer to a declared normal or system user.";
> +      }

This module itself is already doing that
