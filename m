From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oauth2-proxy-multi: init
Date: Sat, 28 Nov 2026 05:12:31 +0000
Message-ID: <576051.rc4725627810@nixpkgs.nixlore.dev>
In-Reply-To: <576051.patch.9da891894dd7@nixpkgs.nixlore.dev>
References: <576051@nixpkgs.nixlore.dev> <576051.patch.9da891894dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576051#discussion_r4725627810
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy-multi.nix b/nixos/modules/services/security/oauth2-proxy-multi.nix
> @@ -0,0 +1,417 @@
> [...]
> +    package = lib.mkPackageOption pkgs "oauth2-proxy" { };
> +
> +    configureNginx = lib.mkOption {
> +      default = config.services.nginx.enable;
> +      defaultText = "services.nginx.enable";
> +      type = lib.types.bool;
> +      description = ''
> +        Automatic configuration of `services.nginx.virtualHosts.$${services.oauth2-proxy-multi.clients.<name>.domain}` to use oauth2-proxy, for every client defined in `services.oauth2-proxy-multi.clients`.

This is misleading. It doesn't actually put the virtual host behind authentication, just exposes oauth2-proxy via a reverse proxy. I don't think this option is necessary.
