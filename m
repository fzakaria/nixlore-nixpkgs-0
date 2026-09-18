From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 18 Sep 2026 21:11:37 +0000
Message-ID: <535319.c5736240501@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5736240501
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7  Here is my config:
```nix
{
  flake.modules.nixos.crowdsec =
    {
      lib,
      inputs,
      config,
      pkgs,
      ...
    }:
    {
      disabledModules = [
        "services/security/crowdsec.nix"
        "services/security/crowdsec-firewall-bouncer.nix"
      ];
      imports = [
        "${inputs.nixpkgs-crowdsec}/nixos/modules/services/security/crowdsec.nix"
        "${inputs.nixpkgs-crowdsec}/nixos/modules/services/security/crowdsec-firewall-bouncer.nix"
      ];

      # SOPS secrets
      sops.secrets = {
        "crowdsec/console-enroll-key" = { };
      };

      # Crowdsec configuration
      services.crowdsec = {
        enable = true;
        package = inputs.nixpkgs-crowdsec.legacyPackages.${pkgs.stdenv.hostPlatform.system}.crowdsec;

        hub.collections = [
          "crowdsecurity/linux"
        ]
        ++ lib.optionals config.services.traefik.enable [
          "crowdsecurity/traefik"
          "crowdsecurity/http-cve"
        ];
        readOnlyPaths = lib.mkIf config.services.traefik.enable [ config.services.traefik.dataDir ];

        settings = {
          console.enrollKeyFile = config.sops.secrets."crowdsec/console-enroll-key".path;
          config.api.server.online_client.credentials_path =
            "${config.services.crowdsec.settings.config.config_paths.data_dir}/online_api_credentials.yaml";
          acquisitions = lib.mkIf config.services.traefik.enable [
            {
              filenames = [ config.services.traefik.staticConfigOptions.accessLog.filePath ];
              labels.type = "traefik";
            }
          ];
        };
      };

      # Firewall bouncer — auto-registers itself with the local LAPI
      services.crowdsec-firewall-bouncer = {
        enable = true;
        registerBouncer.enable = true;
      };
    };
}
```

And the logs from the rebuild:
```bash
warning: the following units failed: crowdsec-firewall-bouncer-register.service, crowdsec-setup.service
× crowdsec-firewall-bouncer-register.service - Register the CrowdSec Firewall Bouncer to the local CrowdSec service
     Loaded: loaded (/etc/systemd/system/crowdsec-firewall-bouncer-register.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2026-09-18 23:10:33 CEST; 10s ago
 Invocation: df84486665a643e1b4149bbdaea874bf
    Process: 205985 ExecStart=/nix/store/a128n39lrmg4s84s6imjswak1r4hfjxa-unit-script-crowdsec-firewall-bouncer-register-start/bin/crowdsec-firewall-bouncer-register-start (code=exited, status=1/FAILURE)
   Main PID: 205985 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 14.7M
        CPU: 191ms

Sep 18 23:10:33 l14m-server-1 crowdsec-firewall-bouncer-register-start[205985]: Checking bouncer registration...
Sep 18 23:10:33 l14m-server-1 crowdsec-firewall-bouncer-register-start[205986]: Error: cscli bouncers list: failed to load Local API: loading online client credentials: open /var/lib/crowdsec/data/online_api_credentials.yaml: no such file or directory
Sep 18 23:10:33 l14m-server-1 crowdsec-firewall-bouncer-register-start[205985]: Bouncer not registered
Sep 18 23:10:33 l14m-server-1 crowdsec-firewall-bouncer-register-start[205985]: Remove any previously saved API key
Sep 18 23:10:33 l14m-server-1 crowdsec-firewall-bouncer-register-start[205985]: Register the bouncer and save the new API key
Sep 18 23:10:33 l14m-server-1 crowdsec-firewall-bouncer-register-start[205985]: Failed to register the bouncer
Sep 18 23:10:33 l14m-server-1 crowdsec-firewall-bouncer-register-start[206010]: Error: cscli bouncers add: failed to load Local API: loading online client credentials: open /var/lib/crowdsec/data/online_api_credentials.yaml: no such file or directory
Sep 18 23:10:33 l14m-server-1 systemd[1]: crowdsec-firewall-bouncer-register.service: Main process exited, code=exited, status=1/FAILURE
Sep 18 23:10:33 l14m-server-1 systemd[1]: crowdsec-firewall-bouncer-register.service: Failed with result 'exit-code'.
Sep 18 23:10:33 l14m-server-1 systemd[1]: Failed to start Register the CrowdSec Firewall Bouncer to the local CrowdSec service.

× crowdsec-setup.service - CrowdSec setup service
     Loaded: loaded (/etc/systemd/system/crowdsec-setup.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2026-09-18 23:10:33 CEST; 11s ago
 Invocation: f849394e2e3840fdbf53e6de566b93f8
    Process: 205936 ExecStartPre=/nix/store/61685rbaxmpigwi3z23i33sv3jyfl70q-coreutils-9.11/bin/chown -R crowdsec:crowdsec /etc/crowdsec/plugins (code=exited, status=0/SUCCESS)
    Process: 205946 ExecStart=/nix/store/54wp4a6hkk8fv335lfb8wh4zgcw2szrl-crowdsec-setup/bin/crowdsec-setup (code=exited, status=1/FAILURE)
   Main PID: 205946 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 13.5M
        CPU: 165ms

Sep 18 23:10:33 l14m-server-1 systemd[1]: Starting CrowdSec setup service...
Sep 18 23:10:33 l14m-server-1 crowdsec-setup[205946]: Updating hub...
Sep 18 23:10:33 l14m-server-1 crowdsec-setup[205952]: Error: while setting up trace directory: mkdir /var/lib/crowdsec/data/trace: read-only file system
Sep 18 23:10:33 l14m-server-1 systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
Sep 18 23:10:33 l14m-server-1 systemd[1]: crowdsec-setup.service: Failed with result 'exit-code'.
Sep 18 23:10:33 l14m-server-1 systemd[1]: Failed to start CrowdSec setup service.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/i90mp3rbrh1h5bdnflw2d4v2i5yj9lal-nixos-system-l14m-server-1-26.05.20260916.4c78701/bin/switch-to-configuration switch' returned non-zero exit status 4.
```
