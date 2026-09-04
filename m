From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/weblate: forced ACME and TLS
Date: Fri, 04 Sep 2026 10:59:37 +0000
Message-ID: <559729.c5539471999@nixpkgs.nixlore.dev>
In-Reply-To: <559729@nixpkgs.nixlore.dev>
References: <559729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559729#issuecomment-5539471999
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, yes I usually limit a module's degrees of freedom until the use case arises to make it more flexible.

While cumbersome, you can already configure Weblate's Nginx to not do TLS:

```nix
{ config, lib, ... }: {

  services.nginx.virtualHosts."${config.services.weblate.localDomain" = {
    forceSSL = lib.mkForce false;
    enableACME = lib.mkForce false;
  };

}
```

or even turn off Nginx completely through similar means, if you want to use a different reverse proxy.

If you feel like this flexibility belongs directly into the module, feel free to open a PR. I only care about wether the degree of freedom is reasonably maintainable.

For example a typical pattern is to reexpose Nginx virtualHost options like `services.weblate.nginx.enable` and `services.weblate.nginx.enableACME`.
