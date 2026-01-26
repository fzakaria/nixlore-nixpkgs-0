From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 26 Jan 2026 21:10:57 +0000
Message-ID: <446307.c3801773894@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3801773894
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I understand what you were asking now. I've sorted out my filenames so I have `deploy_crowdsec.nix` (mine) and `crowdsec_module.nix` and `crowdsec_package.nix` (yours).

I didn't see an updated version of the `crowdsec-firewall-bouncer` module; is there one?

When activating the new config with the right substitute package, I get some different errors:

```
warning: the following units failed: crowdsec-firewall-bouncer-register.service, crowdsec-setup.service, crowdsec.service
× crowdsec-firewall-bouncer-register.service - Register the CrowdSec Firewall Bouncer to the local CrowdSec service
     Loaded: loaded (/etc/systemd/system/crowdsec-firewall-bouncer-register.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2026-01-26 13:55:39 MST; 360ms ago
 Invocation: f6e7aef238764ba5a4d9953a181a7db1
    Process: 128450 ExecStart=/nix/store/sgl63kxrl5b29jhbq03malm7wysc2znp-unit-script-crowdsec-firewall-bouncer-register-start/bin/crowdsec-firewall-bouncer-register-start (code=exited, status=226/NAMESPACE)
   Main PID: 128450 (code=exited, status=226/NAMESPACE)
         IP: 0B in, 0B out
         IO: 4K read, 0B written
   Mem peak: 2M
        CPU: 42ms

Jan 26 13:55:39 x systemd[1]: Starting Register the CrowdSec Firewall Bouncer to the local CrowdSec service...
Jan 26 13:55:39 x (er-start)[128450]: crowdsec-firewall-bouncer-register.service: Failed to set up mount namespacing: /var/lib/private/crowdsec: No such file or directory
Jan 26 13:55:39 x (er-start)[128450]: crowdsec-firewall-bouncer-register.service: Failed at step NAMESPACE spawning /nix/store/sgl63kxrl5b29jhbq03malm7wysc2znp-unit-script-crowdsec-firewall-bouncer-register-start/bin/crowdsec-firewall-bouncer-register-start: No such file or directory
Jan 26 13:55:39 x systemd[1]: crowdsec-firewall-bouncer-register.service: Main process exited, code=exited, status=226/NAMESPACE
Jan 26 13:55:39 x systemd[1]: crowdsec-firewall-bouncer-register.service: Failed with result 'exit-code'.
Jan 26 13:55:39 x systemd[1]: Failed to start Register the CrowdSec Firewall Bouncer to the local CrowdSec service.

× crowdsec-setup.service - CrowdSec setup service
     Loaded: loaded (/etc/systemd/system/crowdsec-setup.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2026-01-26 13:55:38 MST; 1s ago
 Invocation: ec1bfe5cf5844375b684104ea671f725
    Process: 128386 ExecStart=/nix/store/c8iz7xlm1nnmi8hsqhjzjw3h0rgi7jv2-crowdsec-setup/bin/crowdsec-setup (code=exited, status=1/FAILURE)
   Main PID: 128386 (code=exited, status=1/FAILURE)
         IP: 7.1K in, 2.8K out
         IO: 35M read, 81.2M written
   Mem peak: 162.8M
        CPU: 652ms

Jan 26 13:55:36 x systemd[1]: Starting CrowdSec setup service...
Jan 26 13:55:37 x crowdsec-setup[128401]: Nothing to do, the hub index is up to date.
Jan 26 13:55:38 x crowdsec-setup[128386]: No local API credentials currently created. Generating local API credentials...
Jan 26 13:55:38 x crowdsec-setup[128434]: Error: cscli machines add: failed to load Local API: while loading profiles for LAPI: empty profiles path
Jan 26 13:55:38 x systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
Jan 26 13:55:38 x systemd[1]: crowdsec-setup.service: Failed with result 'exit-code'.
Jan 26 13:55:38 x systemd[1]: Failed to start CrowdSec setup service.
Jan 26 13:55:38 x systemd[1]: crowdsec-setup.service: Consumed 652ms CPU time, 162.8M memory peak, 35M read from disk, 81.2M written to disk, 7.1K incoming IP traffic, 2.8K outgoing IP traffic.

× crowdsec.service - CrowdSec Security Engine
     Loaded: loaded (/etc/systemd/system/crowdsec.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2026-01-26 13:55:39 MST; 653ms ago
   Duration: 1d 19h 15min 42.169s
 Invocation: abc22283c7b642c4a7c80f00edd863ac
    Process: 128441 ExecStartPre=/nix/store/pyv0yw0p8zagshm225nz4397v9ds7gzf-crowdsec-1.7.6/bin/crowdsec -c /etc/crowdsec/config.yaml -t -error (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 27M read, 0B written
   Mem peak: 36.7M
        CPU: 222ms

Jan 26 13:55:38 x systemd[1]: Starting CrowdSec Security Engine...
Jan 26 13:55:39 x crowdsec[128441]: time="2026-01-26T13:55:39-07:00" level=info msg="Loading yaml file: '/etc/crowdsec/config.yaml' with additional values from '/etc/crowdsec/config.yaml.local'"
Jan 26 13:55:39 x crowdsec[128441]: time="2026-01-26T13:55:39-07:00" level=fatal msg="loading api client: while reading yaml file: open /var/lib/crowdsec/local_api_credentials.yaml: no such file or directory"
Jan 26 13:55:39 x systemd[1]: crowdsec.service: Control process exited, code=exited, status=1/FAILURE
Jan 26 13:55:39 x systemd[1]: crowdsec.service: Failed with result 'exit-code'.
Jan 26 13:55:39 x systemd[1]: Failed to start CrowdSec Security Engine.
Jan 26 13:55:39 x systemd[1]: crowdsec.service: Consumed 222ms CPU time, 36.7M memory peak, 27M read from disk.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/ljmf4gc850178a5gp4z7znlby68ks5ll-nixos-system-x-25.11.4506.078d69f03934/bin/switch-to-configuration switch' returned non-zero exit status 4.
```
