From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/treewide: use security.pam.pam_unixModulePath everywhere
Date: Mon, 13 Jul 2026 17:58:31 +0000
Message-ID: <535402.rc3572969893@nixpkgs.nixlore.dev>
In-Reply-To: <535402.rc3480247674@nixpkgs.nixlore.dev>
References: <535402@nixpkgs.nixlore.dev> <535402.rc3480247674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535402#discussion_r3572969893
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -567,17 +567,17 @@ in
> [...]
>            password = utils.pam.autoOrderRules [
>              {
>                name = "unix";
>                control = "requisite";
> -              modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
> +              modulePath = config.security.pam.pam_unixModulePath;
>                settings.nullok = true;
> -              settings.yescrypt = true;

Decided we should just remove the hardcoded `yescrypt` in favor of `/etc/login.defs`
