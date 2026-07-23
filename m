From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 23 Jul 2026 21:53:10 +0000
Message-ID: <527821.c5063906365@nixpkgs.nixlore.dev>
In-Reply-To: <527821@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#issuecomment-5063906365
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * changing the caddy and nginx dependencies on iocaine to soft ones

Currently, the `nixos/iocaine` module doesn't configure caddy and/or nginx to depend on iocaine at all. The user of the module would be expected to hook it up themselves. Like this:

A simplified version of how I personally use iocaine with nginx
```nix
let
  upstreamPort = 8080;
  iocainePort = 42069;
in
{
  services.nginx = {
    # POST, PUT, PATCH and QUERY get to go through unscathed
    commonHttpConfig = ''
      map $request_method $upstream_location {
        GET      http://127.0.0.1:${toString iocainePort};
        HEAD     http://127.0.0.1:${toString iocainePort};
        default  http://127.0.0.1:${toString upstreamPort};
      }
    '';

    virtualHosts."example.com" = {
      enableACME = true;
      forceSSL = true;

      extraConfig = ''
        client_max_body_size 512M;
        recursive_error_pages on;
      '';

      locations."/" = {
        proxyPass = "$upstream_location";
        extraConfig = ''
          proxy_cache off;
          proxy_intercept_errors on;
          proxy_pass_header Server;
          proxy_set_header X-Request-ID $request_id;
          proxy_set_header X-Forwarded-For $remote_addr;
          proxy_set_header X-Original-Uri $request_uri;
          error_page 421 = @fallback;
        '';
      };

      locations."@fallback".root = "/var/lib/www";
    };
  };

  services.iocaine = {
    enable = true;
    settings.server.default = {
      bind = "localhost:${toString iocainePort}";
      mode = "http";
      use.handler-from = "default";
    };
  };
}
```
... so I don't think that this needs addressing, at least not in this PR.
