From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Fri, 15 May 2026 18:04:51 +0000
Message-ID: <509038.c4462090529@nixpkgs.nixlore.dev>
In-Reply-To: <509038@nixpkgs.nixlore.dev>
References: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038#issuecomment-4462090529
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May 15 19:42:01 nixos crowdsec-setup[375759]: Error: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory

whoops. I forgot that we are currently using [`environment.etc`](https://search.nixos.org/options?channel=25.11&query=environment.etc) to create the config file there. So:
```bash
sudo systemctl stop crowdsec.service
# remove all files again
sudo rm -rf /etc/crowdsec /var/lib/crowdsec
# create the etc files
sudo systemd-tmpfiles --create
# let's make sure that the setup script gets run...
sudo systemctl start crowdsec-setup.service
# ... and then start crowdsec
sudo systemctl start crowdsec.service
```
now I hope that this will work https://emojis.tornaxo7.de/monkaChrist.png
