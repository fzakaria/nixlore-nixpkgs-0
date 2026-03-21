From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 21 Mar 2026 10:12:59 +0000
Message-ID: <446307.c4103000236@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4103000236
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes it does write in /etc

https://emojis.tornaxo7.de/cat_rage.gif

---

Does anyone know how `cscli parsers install crowdsecurity/geoip-enrich` work? How does it get the hub url from? I've already set [cscli.__hub_url_template__](https://github.com/crowdsecurity/crowdsec/blob/master/pkg/csconfig/cscli.go#L12) to a local adress `http://127.0.0.1/%s/%s`, however, if I still do `cscli parsers install crowdsecurity/geoip-enrich` then it's still trying to download the files from `hub-data.crowdsec.net`. I've already wrote the support and I'm waiting for them but maybe someone here knows the answer.

Here's part of the test if someone wants to see the config:
```nix
{ lib, ... }:
{
  name = "crowdsec-full";
  meta.maintainers = with lib.maintainers; [ tornax ];

  nodes =
    let
      hub-addr = "127.0.0.1";
    in
    {
      crowdsec-full =
        { ... }:
        {
          # crowdsec needs the files from caddy
          systemd.services.crowdsec.after = [ "caddy.service" ];

          services = {
            caddy = {
              enable = true;

              # serve local hub
              virtualHosts = {
                "http://${hub-addr}".extraConfig = ''
                  handle_path /master/* {
                    root ${./hub}
                    file_server
                  }

                  handle_path /geolite/* {
                    root ${./geolite}
                    file_server
                  }
                '';
              };
            };

            # crowdsec-firewall-bouncer.enable = true;

            crowdsec = {
              enable = true;
              autoUpdateService = true;
              openFirewall = true;
              hub = {
                parsers = [
                  "crowdsecurity/geoip-enrich"
                ];
              };
              settings = {
                config = {
                  api = {
                    client = {
                      insecure_skip_verify = true;
                    };
                  };

                  cscli = {
                    hub_branch = "master";
                    __hub_url_template__ = "http://${hub-addr}/%s/%s";
                  };
                };
              };
            };
          };
        };
    };
};

```
