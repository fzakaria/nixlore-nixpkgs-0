From: "nekitdev" <nekitdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] happ: init at 2.15.0
Date: Sat, 18 Jul 2026 09:58:09 +0000
Message-ID: <523059.c5010833433@nixpkgs.nixlore.dev>
In-Reply-To: <523059@nixpkgs.nixlore.dev>
References: <523059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523059#issuecomment-5010833433
X-GitHub-Login: nekitdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small (delayed) update — I managed to harden the service from `9.4` (`UNSAFE`) to `2.0` (`OK`), as reported by `systemd-analyze security`.

TUN mode needs `CAP_NET_ADMIN` and `/dev/net/tun rw` access, those are two of the main things enabled; the sandbox is pretty tight.

The `happd` daemon is rather annoying as it creates the socket at `/tmp/happd.sock` (so could not apply `PrivateTmp` or `DynamicUser`).

Moreover, it's crazy that the daemon also expects access to its config in `~/.config/Happ`, so I had to add additional ACLs to home directories for allowing it to read files.

I can ship `allowUsers = [ "nekit" ]` option that enables the needed ACLs for config directory and its ancestors (already tested locally).

All in all, it was fun to harden the service that does not have its source available (`strace` my beloved!), and the last issue I'm having is the actual core somehow choking itself and connections hang.

I'll report again when I fix that last part of the puzzle!

P.S. I'll probably have to report to upstream developers on how inconsistent their daemon is to choke when stripped of `root` ^^
