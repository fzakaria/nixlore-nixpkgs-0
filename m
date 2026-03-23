From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 23 Mar 2026 22:29:32 +0000
Message-ID: <446307.c4114128333@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4114128333
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
mars 23 23:27:27 mjolnir systemd[1]: Starting CrowdSec setup service...
░░ Subject: A start job for unit crowdsec-setup.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit crowdsec-setup.service has begun execution.
░░ 
░░ The job identifier is 195975.
mars 23 23:27:27 mjolnir crowdsec-setup[285524]: No local online API credentials created. Registering...
mars 23 23:27:27 mjolnir crowdsec-setup[285596]: Error: cscli capi register: failed to load Local API: while loading profiles for LAPI: while opening /etc/crowdsec/profiles.yaml: open /etc/crowdsec/profiles.yaml: no such file or directory
mars 23 23:27:27 mjolnir systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
```

```
mars 23 23:27:18 mjolnir systemd[1]: Starting CrowdSec Security Engine...
░░ Subject: A start job for unit crowdsec.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit crowdsec.service has begun execution.
░░ 
░░ The job identifier is 194405.
mars 23 23:27:18 mjolnir (crowdsec)[281322]: crowdsec.service: Failed to set up mount namespacing: /var/lib/private/crowdsec/plugins: No such file or directory
mars 23 23:27:18 mjolnir (crowdsec)[281322]: crowdsec.service: Failed at step NAMESPACE spawning /nix/store/bfqfrzl6fdhpghg3xhs35b11m6isfx3j-crowdsec-1.7.6/bin/crowdsec: No such file or directory
░░ Subject: Process /nix/store/bfqfrzl6fdhpghg3xhs35b11m6isfx3j-crowdsec-1.7.6/bin/crowdsec could not be executed
```

```
 sudo lsd -la /etc/crowdsec --tree
drwxr-x--- crowdsec crowdsec 16 B Mon Mar 23 23:26:17 2026  crowdsec
drwxr-x--- crowdsec crowdsec  0 B Mon Mar 23 23:26:17 2026 └──  acquis.d

 sudo lsd -la /var/lib/private/crowdsec --tree
drwxr-x--- nobody nogroup 40 B Mon Mar 23 21:48:53 2026  crowdsec
.rw-rw---- nobody nogroup 89 B Mon Mar 23 21:48:42 2026 ├──  console.yaml
drwxr-x--- nobody nogroup  0 B Mon Mar 23 21:48:53 2026 ├──  hub
drwx------ nobody nogroup  0 B Mon Mar 23 21:48:53 2026 └──  trace
```
