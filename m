From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Make sure network is fully configured before starting
Date: Tue, 12 Aug 2025 13:27:41 +0000
Message-ID: <432867.r3110615349@nixpkgs.nixlore.dev>
In-Reply-To: <432867@nixpkgs.nixlore.dev>
References: <432867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432867#pullrequestreview-3110615349
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

NAK. This significantly delays sshd startup, to the point to not starting up at all if for some reason your networking stack decides it's not "online", even though you may have partial connectivity. Especially for sshd this is a no-no.

Quoting from https://systemd.io/NETWORK_ONLINE/ :

> It is strongly recommended not to make use of this target too liberally: for example network server software should generally not pull this in (since server software generally is happy to accept local connections even before any routable network interface is up). Its primary purpose is network client software that cannot operate without network.

If you want to only bind on some IP addresses, set these targets locally in your config instead (or use socket activation).
