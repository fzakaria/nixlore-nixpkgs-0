From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: add support for configuring nginx, add nixos test
Date: Thu, 03 Sep 2026 00:27:58 +0000
Message-ID: <559239.rc3919930294@nixpkgs.nixlore.dev>
In-Reply-To: <559239.patch.70d5d0006dbb@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev> <559239.patch.70d5d0006dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239#discussion_r3919930294
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
> @@ -175,5 +196,25 @@ in
>  
>      };
>  
> +    services.nginx = mkIf cfg.nginx.enable {
> +      enable = true;
> +      virtualHosts.${cfg.nginx.virtualHost} = {
> +        root = dataDir;
> +        locations."/" = {

It might be preferable to `include ${pkgs.selfoss}/.nginx.conf` as described [on the wiki](https://github.com/fossar/selfoss/wiki/Declarative-installation-on-NixOS#nginx) but that will get annoying when we want to serve selfoss [directly from Nix store](https://github.com/fossar/selfoss/wiki/Declarative-installation-on-NixOS#with-immutable-root) so perhaps duplicating it here is unavoidable. The provided config is [not very long](https://github.com/fossar/selfoss/blob/2.19/.nginx.conf) and we would need to duplicate it [for Caddy](https://github.com/fossar/selfoss/issues/1567#issuecomment-5462507296) anyway.

Though, at minimum, we want to deny access to `config.ini`. At least until we switch to immutable root in 2.20 (https://github.com/fossar/selfoss/commit/8ee698c3528870435871b24e813200629f68b626).
