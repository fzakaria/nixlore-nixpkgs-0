From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 12 Feb 2026 22:41:07 +0000
Message-ID: <446307.c3893786165@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3893786165
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cscli hubtest list`: the error seems to originate from [this upstream line](https://github.com/crowdsecurity/crowdsec/blob/356d3111dda77b75e4531c47c6574dbf77f2e433/pkg/hubtest/hubtest.go#L109) so I tried to add the creation of `/var/lib/private/crowdsec/hub/.cache` to the module, but I still get the same error.

`data/detect.yaml`: I tried to add an empty file but I get `cscli setup: parsing /var/lib/crowdsec/data/detect.yaml: EOF`

But really, is it really worthwile to allow `cscli setup` in NixOS ?

Completions: I tried allowing `ALL=(ALL)) NOPASSWD: /run/current-system/sw/bin/cscli` for my user but that didn't work, presumably because it's systemd that's asking for root:

```
 cscli ==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====                                          ─╯
Authentication is required to start transient unit 'run-p113200-i113201.service'.
Authenticating as: Gaël James,gaeljames@gmail.com (gaj)

 cscli setup
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to start transient unit 'run-p112633-i112634.service'.
Authenticating as: Gaël James,gaeljames@gmail.com (gaj)
Password: 
==== AUTHENTICATION COMPLETE ====
Error: cscli setup: parsing /var/lib/crowdsec/data/detect.yaml: EOF
```

versus normal root elevation prompt:

```
 sudo lsd -la /var/lib/private/crowdsec/
[sudo] password for gaj: 
```

If I do `sudo su`, completions don't need a password.
