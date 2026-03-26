From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 26 Mar 2026 20:27:08 +0000
Message-ID: <446307.c4137997617@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4137997617
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so the hanging problem seems to have magically solved itself after just a cold boot and backporting of dc127bfea1c162cdc4e74bd8690719fa1b5bf268 into my fork of nixpkgs. I deleted etc and var and re-installed and all services seem to be running smoothly. I did see these warnings though:
```
 journalctl -xeu crowdsec-setup.service
mars 26 21:06:58 mjolnir systemd[1]: Starting CrowdSec setup service...
░░ Subject: A start job for unit crowdsec-setup.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit crowdsec-setup.service has begun execution.
░░ 
░░ The job identifier is 9958.
mars 26 21:06:58 mjolnir (chown)[79046]: crowdsec-setup.service: ConfigurationDirectory 'crowdsec' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
mars 26 21:06:58 mjolnir (chmod)[79064]: crowdsec-setup.service: ConfigurationDirectory 'crowdsec' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
mars 26 21:06:58 mjolnir crowdsec-setup[79079]: Creating directories...
```
Completions (zsh): strangely they are still working in a sudo su shell, but aren't working in a normal shell: I just get the default file completions. I noticed that if I press tab on a 2nd level autocomplete without a trailing space, systemd will ask for my password, but then won't produce any autocompletes.

https://github.com/user-attachments/assets/3647bb0b-4a93-4ebb-8a59-c5d1c52e8e39

Bash completions work perfectly fine. Also, I don't have any autocomplete issues in zsh other than this one. Maybe it's an upstream problem ? I don't see anything wrong in the nixos pkg.

cscli:
```
 sudo cscli hubtest list
Error: cscli hubtest list: unable to load hubtest: can't find crowdsec binary: exec: "crowdsec": executable file not found in $PATH
````

I've tried a few other random cscli commands and they all work fine.
