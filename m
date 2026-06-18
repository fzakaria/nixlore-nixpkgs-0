From: "cfgrw" <cfgrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenetwork-filesharing: fix recognizing smbd service
Date: Thu, 18 Jun 2026 08:55:44 +0000
Message-ID: <532772.c4739930433@nixpkgs.nixlore.dev>
In-Reply-To: <532772@nixpkgs.nixlore.dev>
References: <532772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532772#issuecomment-4739930433
X-GitHub-Login: cfgrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried adding an alias for `samba-smbd.service` in configuration.nix:
```nix
systemd.services."samba-smbd".aliases = [ "smbd.service" ];
```

However, the plugin's check filters out aliases:
https://invent.kde.org/network/kdenetwork-filesharing/-/blob/master/samba/filepropertiesplugin/servicehelper.cpp?ref_type=heads#L42
