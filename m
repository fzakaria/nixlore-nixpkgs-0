From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Fri, 28 Nov 2025 17:14:02 +0000
Message-ID: <458884.rc2572185802@nixpkgs.nixlore.dev>
In-Reply-To: <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2572185802
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.md b/nixos/modules/services/networking/nextcloud-spreed-signaling.md
> @@ -0,0 +1,71 @@
> [...]
> +      locations."/".proxyPass = "http://127.0.0.1:8080";
> +      locations."/spreed" = {
> +        proxyPass = "http://127.0.0.1:8080/spreed";
> +        extraConfig = ''
> +          proxy_set_header Upgrade $http_upgrade;
> +          proxy_set_header Connection "Upgrade";
> +        '';
> +      };

```suggestion
    virtualHosts."spreed.example.com" = {
      enableACME = true;
      forceSSL = true;
      locations."/" = {
        proxyPass = "http://127.0.0.1:8080";
        recommendedProxySettings = true;
      };
      locations."/spreed" = {
        recommendedProxySettings = true;
        proxyPass = "http://127.0.0.1:8080/spreed";
        extraConfig = ''
          proxy_set_header Upgrade $http_upgrade;
          proxy_set_header Connection "Upgrade";
        '';
      };
```

It's better to set `recommendedProxySettings` per location if it's a example or in a module (in case you do what sandro suggests)
At least for me I have a passthrough nix-cache which breaks if it's set globally.
https://search.nixos.org/options?channel=unstable&show=services.nginx.virtualHosts.%3Cname%3E.locations.%3Cname%3E.recommendedProxySettings
