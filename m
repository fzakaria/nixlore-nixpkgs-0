From: "half-duplex" <half-duplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rtorrent: dump core
Date: Mon, 15 Dec 2025 01:32:58 +0000
Message-ID: <445186.c3652551595@nixpkgs.nixlore.dev>
In-Reply-To: <445186@nixpkgs.nixlore.dev>
References: <445186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445186#issuecomment-3652551595
X-GitHub-Login: half-duplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the chown in the default config to work, rtorrent.service needs `SystemCallFilter=@chown`
```nix
systemd.services.rtorrent.serviceConfig.SystemCallFilter = ["@chown" ];
```
