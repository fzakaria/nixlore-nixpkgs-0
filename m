From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Mon, 06 Oct 2025 22:57:04 +0000
Message-ID: <425872.rc2408924819@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2408924819
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,330 @@
> [...]
> +      enable = true;
> +      virtualHosts.${cfg.nginx.virtualHost} = {
> +        listen = [
> +          {
> +            addr = cfg.host;
> +            port = cfg.port;
> +          }
> +        ];

Could we have an option not to set this at all? I want booklore to listen on port 443 using TLS.

If in my config I got this to work with ` services.nginx.virtualHosts."booklore.example.com".listen = lib.mkForce [ ];`

I also tried to configure:
```
services.booklore = {
  enable = true;
  host = "0.0.0.0";
  port = 443;
};
```
but that doesn't help be because we are listening without setting HTTPs and that caused a redirect loop when `forceSSL` is set.

I believe changing this to include the `ssl` attribute might work as well but I haven't tried it yet. Happy to give it a try if you want to go down that route.
```suggestion
        listen = [
          {
            addr = cfg.host;
            port = cfg.port;
            ssl = cfg.nginx.forceSSL;
          }
        ];
```
