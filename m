From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 23 Mar 2026 20:53:04 +0000
Message-ID: <446307.c4113638075@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4113638075
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied the current branch on my fork of nixpkgs and applied the same working config of my production web server, to my desktop (virgin config).

Setup logs:

```
journalctl -xeu crowdsec-setup --follow
mars 23 21:48:53 mjolnir systemd[1]: Starting CrowdSec setup service...
░░ Subject: A start job for unit crowdsec-setup.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit crowdsec-setup.service has begun execution.
░░ 
░░ The job identifier is 176791.
mars 23 21:48:53 mjolnir (chown)[186730]: crowdsec-setup.service: Found pre-existing public StateDirectory= directory /var/lib/crowdsec, migrating to /var/lib/private/crowdsec.
mars 23 21:48:53 mjolnir (chown)[186730]: crowdsec-setup.service: Apparently, service previously had DynamicUser= turned off, and has now turned it on.
mars 23 21:48:53 mjolnir (chown)[186730]: crowdsec-setup.service: ConfigurationDirectory 'crowdsec' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
mars 23 21:48:53 mjolnir (chmod)[186815]: crowdsec-setup.service: ConfigurationDirectory 'crowdsec' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
mars 23 21:48:53 mjolnir crowdsec-setup[186884]: No local API credentials currently created. Generating local API credentials...
mars 23 21:48:53 mjolnir crowdsec-setup[187209]: Error: cscli machines add: failed to load Local API: loading online client credentials: open /var/lib/crowdsec/online_api_credentials.yaml: no such file or directory
mars 23 21:48:53 mjolnir systemd[1]: crowdsec-setup.service: Main process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit crowdsec-setup.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 1.
mars 23 21:48:53 mjolnir systemd[1]: crowdsec-setup.service: Failed with result 'exit-code'.
```

Crowdsec logs:

```
journalctl -xeu crowdsec --follow
mars 23 21:48:53 mjolnir systemd[1]: Starting CrowdSec Security Engine...
░░ Subject: A start job for unit crowdsec.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit crowdsec.service has begun execution.
░░ 
░░ The job identifier is 176807.
mars 23 21:48:53 mjolnir (crowdsec)[187409]: crowdsec.service: Failed to set up mount namespacing: /var/lib/private/crowdsec/plugins: No such file or directory
mars 23 21:48:53 mjolnir (crowdsec)[187409]: crowdsec.service: Failed at step NAMESPACE spawning /nix/store/bfqfrzl6fdhpghg3xhs35b11m6isfx3j-crowdsec-1.7.6/bin/crowdsec: No such file or directory
░░ Subject: Process /nix/store/bfqfrzl6fdhpghg3xhs35b11m6isfx3j-crowdsec-1.7.6/bin/crowdsec could not be executed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The process /nix/store/bfqfrzl6fdhpghg3xhs35b11m6isfx3j-crowdsec-1.7.6/bin/crowdsec could not be executed and failed.
```

Filesystem:

```
 sudo lsd -la /var/lib/private/crowdsec --tree
drwxr-x--- nobody nogroup 40 B Mon Mar 23 21:48:53 2026  crowdsec
.rw-rw---- nobody nogroup 89 B Mon Mar 23 21:48:42 2026 ├──  console.yaml
drwxr-x--- nobody nogroup  0 B Mon Mar 23 21:48:53 2026 ├──  hub
drwx------ nobody nogroup  0 B Mon Mar 23 21:48:53 2026 └──  trace

 sudo lsd -la /etc/crowdsec --tree
drwxr-x--- crowdsec crowdsec  82 B Mon Mar 23 21:48:42 2026  crowdsec
drwxr-x--- crowdsec crowdsec  46 B Mon Mar 23 21:48:42 2026 ├──  acquis.d
.rwxr-x--- crowdsec crowdsec 424 B Mon Mar 23 21:48:42 2026 │   └──  00-nixos-generated.yaml
drwxr-x--- crowdsec crowdsec 132 B Mon Mar 23 21:48:42 2026 ├──  notifications
lrwxrwxrwx crowdsec crowdsec  53 B Mon Mar 23 21:48:42 2026 │   ├──  0-nixos-generated.yaml ⇒ /nix/store/qickwln4a90xkpxh5qvxp9xiwj1gkfl9-file.yaml
lrwxrwxrwx crowdsec crowdsec  53 B Mon Mar 23 21:48:42 2026 │   ├──  1-nixos-generated.yaml ⇒ /nix/store/6lglvl07nhl2jsflfhsjkvqi3ini17s2-file.yaml
lrwxrwxrwx crowdsec crowdsec  53 B Mon Mar 23 21:48:42 2026 │   └──  2-nixos-generated.yaml ⇒ /nix/store/km2rqqphnk2z4nbq9zdihlfw1i7wqj47-file.yaml
drwxr-x--- crowdsec crowdsec  20 B Mon Mar 23 21:48:42 2026 ├──  parsers
drwxr-x--- crowdsec crowdsec  44 B Mon Mar 23 21:48:42 2026 │   └──  s02-enrich
lrwxrwxrwx crowdsec crowdsec  53 B Mon Mar 23 21:48:42 2026 │       └──  0-nixos-generated.yaml ⇒ /nix/store/5n898xpw4zx9zj2h6gllrwjmg03kna7b-file.yaml
.rwxr-x--- crowdsec crowdsec 637 B Mon Mar 23 21:48:42 2026 └──  profiles.yaml
```
