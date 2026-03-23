From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 23 Mar 2026 19:18:50 +0000
Message-ID: <446307.c4113113208@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4113113208
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing things to see why I was needing the /state/hub thingy. I disabled CrowdSec in my config, cleaned the store and the /etc and /var/lib folders. When I tried enabling it again with your updated PR, the `crowdsec-setup.service` always fails with the following log:

```
× crowdsec-setup.service - CrowdSec setup service
     Loaded: loaded ([/etc/systemd/system/crowdsec-setup.service](file://beelink/etc/systemd/system/crowdsec-setup.service); enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2026-03-23 20:13:58 CET; 15s ago
 Invocation: b91a535df5b9405888bb3c8620e3e065
    Process: 4981 ExecStartPre=/nix/store/hlxw2q9qansq7bn52xvlb5badw3z1v8s-coreutils-9.10/bin/chown crowdsec:crowdsec -R /etc/crowdsec (code=exited, status=0/SUCCESS)
    Process: 5001 ExecStartPre=/nix/store/hlxw2q9qansq7bn52xvlb5badw3z1v8s-coreutils-9.10/bin/chmod 750 -R /etc/crowdsec (code=exited, status=0/SUCCESS)
    Process: 5022 ExecStart=/nix/store/sgzkfh6ksi3jcdz5xg2sj27p44vpfgpf-crowdsec-setup/bin/crowdsec-setup (code=exited, status=1/FAILURE)
   Main PID: 5022 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 39.9M read, 0B written
   Mem peak: 51.3M
        CPU: 152ms

Mar 23 20:13:58 beelink systemd[1]: Starting CrowdSec setup service...
Mar 23 20:13:58 beelink (chown)[4981]: crowdsec-setup.service: ConfigurationDirectory 'crowdsec' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
Mar 23 20:13:58 beelink (chmod)[5001]: crowdsec-setup.service: ConfigurationDirectory 'crowdsec' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
Mar 23 20:13:58 beelink crowdsec-setup[5022]: No local API credentials currently created. Generating local API credentials...
Mar 23 20:13:58 beelink crowdsec-setup[5074]: Error: cscli machines add: failed to load Local API: loading online client credentials: open /var/lib/crowdsec/online_api_credentials.yaml: no such file or directory
Mar 23 20:13:58 beelink systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
Mar 23 20:13:58 beelink systemd[1]: crowdsec-setup.service: Failed with result 'exit-code'.
Mar 23 20:13:58 beelink systemd[1]: Failed to start CrowdSec setup service.
Mar 23 20:13:58 beelink systemd[1]: crowdsec-setup.service: Consumed 152ms CPU time over 274ms wall clock time, 51.3M memory peak, 39.9M read from disk.
```

Any clues as to what is happening? It seems to fail in one of the lines of the setup script that calls on `cscli`.
