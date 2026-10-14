From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Wed, 14 Oct 2026 11:15:21 +0000
Message-ID: <506976.rc4270045953@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4270045953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
> @@ -0,0 +1,536 @@
> [...]
> +
> +    services.nginx = lib.mkIf cfg.nginx.enable {
> +      enable = true;
> +      virtualHosts.${cfg.domain} = {
> +        enableACME = isTrue env.GRADIENT_USE_TLS && cfg.nginx.manageTls;
> +        forceSSL = isTrue env.GRADIENT_USE_TLS && cfg.nginx.manageTls;
> +        http2 = true;
> +        http3 = isTrue (env.GRADIENT_USE_QUIC or false);

```suggestion
        enableACME = lib.mkDefault (isTrue env.GRADIENT_USE_TLS && cfg.nginx.manageTls);
        forceSSL = lib.mkDefault (isTrue env.GRADIENT_USE_TLS && cfg.nginx.manageTls);
        http2 = true;
        http3 = lib.mkDefault (isTrue (env.GRADIENT_USE_QUIC or false));
```
