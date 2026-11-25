From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretix: starts but only shows Bad Request
Date: Wed, 25 Nov 2026 16:26:30 +0000
Message-ID: <593145.c7167985237@nixpkgs.nixlore.dev>
In-Reply-To: <593145@nixpkgs.nixlore.dev>
References: <593145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593145#issuecomment-7167985237
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness, here is the relevant config:
```nix
  environment.persistence."/persist" = {
    directories = [
      "/var/cache/pretix"
      "/var/lib/pretix"
      "/var/log/pretix"
    ];
  };

  services.pretix = {
    enable = true;
    plugins = with config.services.pretix.package.plugins; [
      mollie
    ];
    celery.extraArgs = [
      "--concurrency"
      "1"
    ];
    settings = {
      pretix = {
        instance_name = "My webshop";
        url = "https://shop.mydomain.com";
      };
      mail.from = "orders@mydomain.com";
    };
    nginx = {
      enable = true;
      domain = "shop.mydomain.com";
    };
  };
  services.nginx = {
    virtualHosts."shop.mydomain.com" = {
      forceSSL = true;
      useACMEHost = "mydomain.com";
    };
  };
```
