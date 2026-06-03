From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 03 Jun 2026 13:41:37 +0000
Message-ID: <446307.c4612951879@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4612951879
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using flakes und unstable and tried it this way:
```nix
inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    crowdsec-module = {
      url = "github:TornaxO7/nixpkgs/crowdsec";
      flake = false;
    };
```
Then I disabled the nixpkgs module for one testhost:
```nix
modules = [
            ./hosts/host.nix
            (
              { config, lib, ... }:
              {
                disabledModules = [
                  "services/security/crowdsec.nix"
                ];
              }
            )
            "${crowdsec-module}/nixos/modules/services/security/crowdsec.nix"
          ];
```
The build was ok, I tried `cscli metrics`and got this: `WARNING fetching metrics: Get "http://127.0.0.1:6060/metrics": dial tcp 127.0.0.1:6060: connect: connection refused `
The I looked at crowdsec-setup:
```
systemctl status crowdsec-setup
× crowdsec-setup.service - CrowdSec setup service
     Loaded: loaded (/etc/systemd/system/crowdsec-setup.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Wed 2026-06-03 15:30:59 CEST; 6min ago
 Invocation: cca8edeb0d3943c5a7776ca67d38638b
    Process: 337 ExecStartPre=/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/chown crowdsec:crowdsec -R /etc/crowdsec (code=exited, status=0/SUCCESS)
    Process: 340 ExecStartPre=/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/chmod 750 -R /etc/crowdsec (code=exited, status=0/SUCCESS)
    Process: 343 ExecStart=/nix/store/y1lrzzr5p70n6qp5ba0ib96snpx16qcj-crowdsec-setup/bin/crowdsec-setup (code=exited, status=1/FAILURE)
   Main PID: 343 (code=exited, status=1/FAILURE)
         IO: 1M read, 0B written
   Mem peak: 2.7M
        CPU: 131ms

Jun 03 15:30:59 host systemd[1]: Starting CrowdSec setup service...
Jun 03 15:30:59 host (chown)[337]: crowdsec-setup.service: Found pre-existing public StateDirectory= directory /var/lib/crowdsec, migrating to /var/lib/private/crowdsec.
Jun 03 15:30:59 host (chown)[337]: crowdsec-setup.service: Apparently, service previously had DynamicUser= turned off, and has now turned it on.
Jun 03 15:30:59 host crowdsec-setup[343]: Creating directories...
Jun 03 15:30:59 host crowdsec-setup[343]: Installing notification plugins...
Jun 03 15:30:59 host crowdsec-setup[349]: install: cannot stat '/nix/store/2addxwpzhnmfmm02sbv6sir5w2f336y6-crowdsec-1.7.7/libexec/crowdsec/plugins/notification-dummy': Datei oder Verzeichnis nicht gefunden
Jun 03 15:30:59 host systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
Jun 03 15:30:59 host systemd[1]: crowdsec-setup.service: Failed with result 'exit-code'.
Jun 03 15:30:59 host systemd[1]: Failed to start CrowdSec setup service.
Jun 03 15:30:59 host systemd[1]: crowdsec-setup.service: Consumed 131ms CPU time over 216ms wall clock time, 2.7M memory peak, 1M read from disk.
```
Not sure if it should work with this input...
I used the same config as before, only with the new syntax. My config:
```nix
crowdsec = {
        enable = true;
        autoUpdateService = true;
        hub.collections = [
          "crowdsecurity/linux"
          "crowdsecurity/nginx"
        ];
        settings = {
          config.api.client.credentials_path = "${config.age.secrets.host-crowdsec-lapi-credentials.path}";
          acquisitions = [
            {
              source = "file";
              filenames = [
                "/var/log/nginx/*.log"
              ];
              labels = {
                type = "nginx";
              };
            }
          ];
          parsers.s02Enrich = [
            {
              name = "local_network_whitelist";
              description = "Ignore local LAN IPs";
              whitelist = {
                reason = "Local network IP";
                cidr = [
                  "192.168.190.0/24"
                ];
              };
            }
          ];
        };
      };
```
