From: "betaigeuze" <betaigeuze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Fri, 15 May 2026 17:47:40 +0000
Message-ID: <509038.c4461983246@nixpkgs.nixlore.dev>
In-Reply-To: <509038@nixpkgs.nixlore.dev>
References: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038#issuecomment-4461983246
X-GitHub-Login: betaigeuze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did as instructed and when starting `sudo systemctl start crowdsec-setup.service` I get the following log output for the setup service:
```bash
May 15 19:42:01 nixos systemd[1]: Starting CrowdSec setup service...
May 15 19:42:01 nixos crowdsec-setup[375746]: Creating directories...
May 15 19:42:01 nixos crowdsec-setup[375746]: Installing notification plugins...
May 15 19:42:01 nixos crowdsec-setup[375746]: Creating files...
May 15 19:42:01 nixos crowdsec-setup[375746]: Updating hub...
May 15 19:42:01 nixos crowdsec-setup[375759]: Error: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory
May 15 19:42:01 nixos systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
May 15 19:42:01 nixos systemd[1]: crowdsec-setup.service: Failed with result 'exit-code'.
May 15 19:42:01 nixos systemd[1]: Failed to start CrowdSec setup service.
May 15 19:42:01 nixos systemd[1]: crowdsec-setup.service: Consumed 224ms CPU time over 259ms wall clock time, 129.7M memory peak.
```

Just to give you some more pointers - I tried starting `crowdsec.service` directly and got the following logs:
```bash
May 15 19:41:42 nixos systemd[1]: Starting CrowdSec Security Engine...
May 15 19:41:42 nixos (crowdsec)[375535]: crowdsec.service: Failed to set up mount namespacing: /etc/crowdsec/plugins: No such file or directory
May 15 19:41:42 nixos (crowdsec)[375535]: crowdsec.service: Failed at step NAMESPACE spawning /nix/store/b4qhpga13nhhcm5by9h105fzh72vd7zx-crowdsec-1.7.6/bin/crowdsec: No such file or directory
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Control process exited, code=exited, status=226/NAMESPACE
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Failed with result 'exit-code'.
May 15 19:41:42 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Scheduled restart job immediately on client request, restart counter is at 4.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 19:41:42 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 19:41:42 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 19:41:42 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 19:41:42 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 19:41:42 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 19:41:42 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 19:41:43 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 19:41:43 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 19:41:43 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 19:44:45 nixos systemd[1]: Starting CrowdSec Security Engine...
May 15 19:44:45 nixos crowdsec[375880]: time="2026-05-15T19:44:45+02:00" level=fatal msg="while loading configuration file: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory"
May 15 19:44:45 nixos systemd[1]: crowdsec.service: Control process exited, code=exited, status=1/FAILURE
May 15 19:44:45 nixos systemd[1]: crowdsec.service: Failed with result 'exit-code'.
May 15 19:44:45 nixos systemd[1]: Failed to start CrowdSec Security Engine.
```

Are you able to make sense of this?
