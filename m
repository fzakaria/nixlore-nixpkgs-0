From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Wed, 25 Nov 2026 08:07:26 +0000
Message-ID: <568938.rc4692019472@nixpkgs.nixlore.dev>
In-Reply-To: <568938.rc4596608097@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.rc4596608097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4692019472
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/liberaforms/reverse-proxy.nix b/nixos/modules/services/networking/liberaforms/reverse-proxy.nix
> @@ -0,0 +1,182 @@
> [...]
> +
> +    services.liberaforms.settings.BASE_URL = lib.mkDefault "${
> +      if cfg.reverseProxy.ssl then "https" else "http"
> +    }://${cfg.reverseProxy.host}";
> +
> +    services.caddy = lib.mkIf (cfg.reverseProxy.webserver ? caddy) {
> +      enable = true;
> +      virtualHosts.${cfg.settings.url} = lib.mkMerge [

Actually, this needs to be `reverseProxy.host`, but the issue was not caught since caddy is not tested. To make things simpler, I just removed caddy as you requested in another comment.
