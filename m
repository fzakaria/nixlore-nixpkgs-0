From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 26 Jan 2026 22:27:19 +0000
Message-ID: <446307.c3802052404@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3802052404
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah nice, cheers. I am still having trouble starting up crowdsec/crowdsec-setup, probably missing a prerequisite step...?

```
Jan 26 15:23:26 x systemd[1]: Starting CrowdSec setup service...
Jan 26 15:23:27 x crowdsec-setup[132453]: Nothing to do, the hub index is up to date.
Jan 26 15:23:27 x crowdsec-setup[132449]: No local API credentials currently created. Generating local API credentials...
Jan 26 15:23:28 x crowdsec-setup[132468]: Error: cscli machines add: failed to load Local API: while loading profiles for LAPI: empty profiles path
Jan 26 15:23:28 x systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
Jan 26 15:23:28 x systemd[1]: crowdsec-setup.service: Failed with result 'exit-code'.
Jan 26 15:23:28 x systemd[1]: Failed to start CrowdSec setup service.
Jan 26 15:23:28 x systemd[1]: crowdsec-setup.service: Consumed 563ms CPU time, 128.4M memory peak, 292K read from disk, 81.2M written to disk, 7.1K incoming IP traffic, 2.7K outgoing IP traffic.
Jan 26 15:23:28 x systemd[1]: Starting CrowdSec Security Engine...
Jan 26 15:23:28 x crowdsec[132476]: time="2026-01-26T15:23:28-07:00" level=info msg="Loading yaml file: '/etc/crowdsec/config.yaml' with additional values from '/etc/crowdsec/config.yaml.local'"
Jan 26 15:23:28 x crowdsec[132476]: time="2026-01-26T15:23:28-07:00" level=fatal msg="loading api client: while reading yaml file: open /var/lib/crowdsec/local_api_credentials.yaml: no such file or directory"
Jan 26 15:23:28 x systemd[1]: crowdsec.service: Control process exited, code=exited, status=1/FAILURE
Jan 26 15:23:28 x systemd[1]: crowdsec.service: Failed with result 'exit-code'.
Jan 26 15:23:28 x systemd[1]: Failed to start CrowdSec Security Engine.
```

which looks like this (in the setup script) is failing:

https://github.com/NixOS/nixpkgs/blob/675f4916e2642169f362d67a5f98782a853c9bfd/nixos/modules/services/security/crowdsec.nix#L624-L629
