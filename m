From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 19 Jan 2026 06:49:02 +0000
Message-ID: <446307.c3766725972@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3766725972
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man. This is really annyoing:
```
crowdsec.service: ConfigurationDirectory 'crowdsec' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
crowdsec.service: ConfigurationDirectory 'crowdsec/acquis.d' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
Nothing to do, the hub index is up to date.
crowdsec.service: ConfigurationDirectory 'crowdsec' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
crowdsec.service: ConfigurationDirectory 'crowdsec/acquis.d' already exists but the mode is different. (File system: 755 ConfigurationDirectoryMode: 750)
```
I'm not able to fix this.
I've tried to add this:
```bash
              after = [
                "network-online.target"

                "systemd-tmpfiles-setup.service"
                "systemd-tmpfiles-setup-dev-early.service"
                "systemd-tmpfiles-setup-dev.service"
                "systemd-tmpfiles-clean.service"
                "systemd-tmpfiles-clean.timer"
              ];
```
to the `crowdsec` service but I'm still getting the waring. Only if I do `sudo systemd-tmpfiles --create` after the `crowdsec` service started (with the warning) and restart `crowdsec`, the warning disappears. https://tornaxo7.de/emojis/peepoRage.png
