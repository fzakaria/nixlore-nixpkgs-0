From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Fri, 15 May 2026 18:39:32 +0000
Message-ID: <509038.c4462359813@nixpkgs.nixlore.dev>
In-Reply-To: <509038@nixpkgs.nixlore.dev>
References: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038#issuecomment-4462359813
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ pkgs
, ...
}:
let
  crowdsec-package = pkgs.callPackage ./tmp/package.nix { };
in
{

  disabledModules = [
    "services/security/crowdsec.nix"
    "services/security/crowdsec-firewall-bouncer.nix"
  ];

  imports = [
    ./tmp/crowdsec.nix
    ./tmp/crowdsec-firewall-bouncer.nix
  ];

  config = {
    services.crowdsec = {
      enable = true;
      package = crowdsec-package;
      name = "some-machine-name";

      settings = {

        config = {
          api = {
            # client.credentials_path = "/var/lib/crowdsec//lapi-credentials.yaml";
            server = {
              listen_uri = "127.0.0.1:8081";
            };
          };
        };
      };
      hub.collections = [
        "crowdsecurity/sshd"
        "crowdsecurity/traefik"
      ];
    };
    services.crowdsec-firewall-bouncer = {
      enable = true;
    };
  };
}
```
this config works fine for me except for an error which seems to be from crowdsec itself:
```
Mai 15 20:38:09 pc crowdsec[284341]: time="2026-05-15T20:38:09+02:00" level=fatal msg="crowdsec init: while loading scenarios: bucket crowdsecurity/http-technology-probing: invalid filter 'if (evt.Meta.service == 'http' and\n    evt.Meta.log_type in ['http_access-log', 'http_error-log'] and\n    evt.Meta.http_status in ['404', '403'])\n  {\n    let target_technology = LookupFile(evt.Meta.http_path, \"technology_probing.json\");\n    target_technology != \"\" ? evt.SetMeta(\"target_technology\", target_technology)  : false\n  } else { false }\n' in /etc/crowdsec/scenarios/http-technology-probing.yaml: unknown name LookupFile (5:29)\n |     let target_technology = LookupFile(evt.Meta.http_path, \"technology_probing.json\");\n | ............................^"
```
https://emojis.tornaxo7.de/thonk.png
