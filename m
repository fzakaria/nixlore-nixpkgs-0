From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Fri, 15 May 2026 13:49:27 +0000
Message-ID: <509038.c4460300444@nixpkgs.nixlore.dev>
In-Reply-To: <509038@nixpkgs.nixlore.dev>
References: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038#issuecomment-4460300444
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> loading api client: while reading yaml file: open /var/lib/crowdsec/data/local_api_credentials.yaml: no such file or directory"

What are the lines before this error message? https://emojis.tornaxo7.de/monkaHmm.png That's indeed weird.

Hm... let's try the following:
```bash
sudo systemctl stop crowdsec.service
# remove all files again
sudo rm -rf /etc/crowdsec /var/lib/crowdsec
# let's make sure that the setup script gets run...
sudo systemctl start crowdsec-setup.service
# ... and then start crowdsec
sudo systemctl start crowdsec.service
```
