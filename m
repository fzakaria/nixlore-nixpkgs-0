From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: Quotes arround environment variable are misinterpreted.
Date: Thu, 14 May 2026 08:07:19 +0000
Message-ID: <490489.c4448878569@nixpkgs.nixlore.dev>
In-Reply-To: <490489@nixpkgs.nixlore.dev>
References: <490489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490489#issuecomment-4448878569
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rostby at present homepage will only replace environment variables and only if they start with `HOMEPAGE_VAR_` so bash expansions or the like are not feasible. The only way to do it is to inject the secrets as environment variables to the homepage process so either via `services.homepage-dashboard.environmentFile` or `systemd.services.homepage-dashboard.serviceConfig.EnvironmentFile`.

I use the latter, even though it's not really designed for it, because I have multiple modules and EnvironmentFile at the service level will not accept to be defined many times. What do instead is something along these lines:
```nix
{ config, ... }:
    {
      # Inject the secret in the systemd unit of homepage
      systemd.services.homepage-dashboard.serviceConfig.EnvironmentFile = [
        config.sops.secrets.immich_dashboard_config.path
      ];
      services.homepage-dashboard = {
        services = [
          {
            "Archives" = [
              {
                "Photos - Immich" = {
                  icon = "immich";
                  href = "https://immich.url";
                  widget = {
                    type = "immich";
                    url = "https://immich.url";
                    # Do the replacement with the variable injected before
                    key = "{{HOMEPAGE_VAR_IMMICH_TOKEN}}";
                    version = 2;
                  };
                };
              }
            ];
          }
        ];
      };
    };
```
The secret must contain an env file understandable by systemd for instance I have something like this 
```yaml
dashboard_config: |
    HOMEPAGE_VAR_IMMICH_TOKEN=myToken
```
