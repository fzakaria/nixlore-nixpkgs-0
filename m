From: "betaigeuze" <betaigeuze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Fri, 15 May 2026 18:16:45 +0000
Message-ID: <509038.c4462166365@nixpkgs.nixlore.dev>
In-Reply-To: <509038@nixpkgs.nixlore.dev>
References: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038#issuecomment-4462166365
X-GitHub-Login: betaigeuze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found a typo in my collections option...
```nix
      hub.collections = [
        "crowdsecurity/sshd"
        "crowdsecurity-traefik"
      ];
```

Not sure how far reaching the effects were, but I corrected this and rebuilt anyway.

Then followed your steps but it already failed at the `crowdsec-setup.service` step again:
`journalctl -u crowdsec-setup.service -n 50 --no-pager `
```sh
May 15 20:11:06 nixos crowdsec-setup[379002]: enabling collections:crowdsecurity/http-cve
May 15 20:11:06 nixos crowdsec-setup[379002]: enabling collections:crowdsecurity/base-http-scenarios
May 15 20:11:06 nixos crowdsec-setup[379002]: enabling collections:crowdsecurity/traefik
May 15 20:11:06 nixos crowdsec-setup[379002]: Run 'sudo systemctl reload crowdsec' for the new configuration to be effective.
May 15 20:11:06 nixos crowdsec-setup[378982]: Completed crowdsec setup
May 15 20:11:06 nixos systemd[1]: crowdsec-setup.service: Deactivated successfully.
May 15 20:11:06 nixos systemd[1]: Finished CrowdSec setup service.
May 15 20:11:06 nixos systemd[1]: crowdsec-setup.service: Consumed 586ms CPU time over 2.570s wall clock time, 141.7M memory peak, 1.8M read from disk, 352K written to disk, 132.6K incoming IP traffic, 27.2K outgoing IP traffic.
May 15 20:13:38 nixos systemd[1]: Starting CrowdSec setup service...
May 15 20:13:38 nixos crowdsec-setup[381030]: Creating directories...
May 15 20:13:38 nixos crowdsec-setup[381030]: Installing notification plugins...
May 15 20:13:39 nixos crowdsec-setup[381030]: Creating files...
May 15 20:13:39 nixos crowdsec-setup[381030]: Updating hub...
May 15 20:13:39 nixos crowdsec-setup[381043]: Error: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory
May 15 20:13:39 nixos systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
May 15 20:13:39 nixos systemd[1]: crowdsec-setup.service: Failed with result 'exit-code'.
May 15 20:13:39 nixos systemd[1]: Failed to start CrowdSec setup service.
```

`journalctl -u crowdsec.service -n 50 --no-pager`
```sh
May 15 20:13:05 nixos systemd[1]: crowdsec.service: Failed with result 'exit-code'.
May 15 20:13:05 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:05 nixos systemd[1]: crowdsec.service: Consumed 1.356s CPU time over 1.015s wall clock time, 34.1M memory peak.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Scheduled restart job immediately on client request, restart counter is at 1.
May 15 20:13:14 nixos systemd[1]: Starting CrowdSec Security Engine...
May 15 20:13:14 nixos (crowdsec)[380734]: crowdsec.service: Failed to set up mount namespacing: /etc/crowdsec/plugins: No such file or directory
May 15 20:13:14 nixos (crowdsec)[380734]: crowdsec.service: Failed at step NAMESPACE spawning /nix/store/b4qhpga13nhhcm5by9h105fzh72vd7zx-crowdsec-1.7.6/bin/crowdsec: No such file or directory
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Control process exited, code=exited, status=226/NAMESPACE
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Failed with result 'exit-code'.
May 15 20:13:14 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Scheduled restart job immediately on client request, restart counter is at 2.
May 15 20:13:14 nixos systemd[1]: Starting CrowdSec Security Engine...
May 15 20:13:14 nixos (crowdsec)[380744]: crowdsec.service: Failed to set up mount namespacing: /etc/crowdsec/plugins: No such file or directory
May 15 20:13:14 nixos (crowdsec)[380744]: crowdsec.service: Failed at step NAMESPACE spawning /nix/store/b4qhpga13nhhcm5by9h105fzh72vd7zx-crowdsec-1.7.6/bin/crowdsec: No such file or directory
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Control process exited, code=exited, status=226/NAMESPACE
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Failed with result 'exit-code'.
May 15 20:13:14 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Scheduled restart job immediately on client request, restart counter is at 3.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 20:13:14 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 20:13:14 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 20:13:14 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 20:13:14 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 20:13:14 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 20:13:14 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:15 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 20:13:15 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 20:13:15 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:15 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 20:13:15 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 20:13:15 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:15 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 20:13:15 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 20:13:15 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:15 nixos systemd[1]: crowdsec.service: Start request repeated too quickly.
May 15 20:13:15 nixos systemd[1]: crowdsec.service: Failed with result 'start-limit-hit'.
May 15 20:13:15 nixos systemd[1]: Failed to start CrowdSec Security Engine.
May 15 20:13:52 nixos systemd[1]: Starting CrowdSec Security Engine...
May 15 20:13:52 nixos crowdsec[381091]: time="2026-05-15T20:13:52+02:00" level=fatal msg="while loading configuration file: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory"
May 15 20:13:52 nixos systemd[1]: crowdsec.service: Control process exited, code=exited, status=1/FAILURE
May 15 20:13:52 nixos systemd[1]: crowdsec.service: Failed with result 'exit-code'.
May 15 20:13:52 nixos systemd[1]: Failed to start CrowdSec Security Engine.
```

Any new clues?

A few extra notes - I had failures with every rebuild so far (as nix restarts the services automatically), but it didn't fail after I corrected the typo. Only after deleting the directories again, running the tempfile command and restarting the services did it fail on me again, so maybe we're missing a step here?
