From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 30 Dec 2025 22:49:05 +0000
Message-ID: <446307.c3700732326@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3700732326
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `crowdsec.settings.general.console.tokenFile = <path>`

causes an error in `crowdsec-firewall-bouncer-register-start`:
```
× crowdsec-firewall-bouncer-register.service - Register the CrowdSec Firewall Bouncer to the local CrowdSec service
     Loaded: loaded (/etc/systemd/system/crowdsec-firewall-bouncer-register.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Tue 2025-12-30 23:45:29 CET; 827ms ago
 Invocation: 2708c1d2b5f34a6cbe2f114dd45ddc40
    Process: 1570475 ExecStart=/nix/store/z9nqm0mdl8mlm5qjx4j3104qpahc97b4-unit-script-crowdsec-firewall-bouncer-register-start/bin/crowdsec-firewall-bouncer-register-start (code=exited, status=1/FAILURE)
   Main PID: 1570475 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 36.9M
        CPU: 918ms

déc. 30 23:45:28 aero-server systemd[1]: Starting Register the CrowdSec Firewall Bouncer to the local CrowdSec service...
déc. 30 23:45:29 aero-server crowdsec-firewall-bouncer-register-start[1572580]: Error: /etc/crowdsec/config.yaml: yaml: unmarshal errors:
déc. 30 23:45:29 aero-server crowdsec-firewall-bouncer-register-start[1572580]:   line 24: field console not found in type csconfig.Config
déc. 30 23:45:29 aero-server crowdsec-firewall-bouncer-register-start[1577574]: Error: /etc/crowdsec/config.yaml: yaml: unmarshal errors:
déc. 30 23:45:29 aero-server crowdsec-firewall-bouncer-register-start[1577574]:   line 24: field console not found in type csconfig.Config
déc. 30 23:45:29 aero-server systemd[1]: crowdsec-firewall-bouncer-register.service: Main process exited, code=exited, status=1/FAILURE
déc. 30 23:45:29 aero-server systemd[1]: crowdsec-firewall-bouncer-register.service: Failed with result 'exit-code'.
déc. 30 23:45:29 aero-server systemd[1]: Failed to start Register the CrowdSec Firewall Bouncer to the local CrowdSec service.
```
