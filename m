From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 18 Sep 2026 13:54:00 +0000
Message-ID: <535319.c5730998593@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5730998593
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i defined only `enable=true`:

```
wrz 18 20:53:16 she crowdsec[1712481]: time="2026-09-18T20:53:16+07:00" level=info msg="Loading yaml file: '/etc/crowdsec/config.yaml' with additional values from '/etc/crowdsec/config.yaml.local'"
wrz 18 20:53:16 she crowdsec[1712481]: time="2026-09-18T20:53:16+07:00" level=fatal msg="while setting up trace directory: mkdir /var/lib/crowdsec/data/trace: read-only file system"
wrz 18 20:53:16 she systemd[1]: crowdsec.service: Control process exited, code=exited, status=1/FAILURE
```

```
$ ls -al /var/lib/crowdsec/data/
Permissions Size User     Group    Date Modified Name
drwxr-xr-x     - crowdsec crowdsec 18 wrz 20:49   hub
.rw-r--r--    97 crowdsec crowdsec 18 wrz 20:49   console.yaml
lrwxrwxrwx     - root     root     18 wrz 20:49   detect.yaml -> /nix/store/drcfh463ijva5pm50nn0ljylvhsg6ai3-crowdsec-1.8.1/share/crowdsec/config/detect.yaml
```
