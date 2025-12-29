From: "alexcepoi" <alexcepoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rtorrent: dump core
Date: Mon, 29 Dec 2025 18:44:15 +0000
Message-ID: <445186.c3697237211@nixpkgs.nixlore.dev>
In-Reply-To: <445186@nixpkgs.nixlore.dev>
References: <445186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445186#issuecomment-3697237211
X-GitHub-Login: alexcepoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is still broken after #470991 

The issue seems to be that `@chown` must come after `~@privileged`

Both the two suggested mitigations above actually achieve this and make the problem go away:

> systemd.services.rtorrent.serviceConfig.SystemCallFilter = ["@chown" ];

> systemd.services.rtorrent.serviceConfig.SystemCallFilter = lib.mkAfter [
>   "fchownat"
> ];
