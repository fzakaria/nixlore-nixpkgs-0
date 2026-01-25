From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 25 Jan 2026 16:08:40 +0000
Message-ID: <446307.c3796877777@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3796877777
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating to the latest version (from a version dating before the comments that required some adaptations in my config), `systemctl status crowdsec.service` now shows it has an error on startup:

`plugin broker: loading plugin: fork/exec /var/lib/crowdsec/plugins/notification-http: operation not permitted`

Any idea how to fix this ?

```
janv. 25 16:59:02 aero-server systemd[1]: Starting CrowdSec Security Engine...
janv. 25 16:59:03 aero-server crowdsec[96718]: time="2026-01-25T16:59:03+01:00" level=info msg="Loading yaml file: '/etc/crowdsec/config.yaml' with additional values from '/etc/crowdsec/config.yaml.local'"
janv. 25 16:59:03 aero-server crowdsec[96718]: time="2026-01-25T16:59:03+01:00" level=debug msg="starting plugin" args="[/var/lib/crowdsec/plugins/notification-http]" module=plugin path=/var/lib/crowdsec/plugins/notification-http
janv. 25 16:59:03 aero-server crowdsec[96718]: time="2026-01-25T16:59:03+01:00" level=fatal msg="api server init: plugin broker: loading plugin: fork/exec /var/lib/crowdsec/plugins/notification-http: operation not permitted"
janv. 25 16:59:03 aero-server systemd[1]: crowdsec.service: Control process exited, code=exited, status=1/FAILURE
```
