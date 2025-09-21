From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rutorrent: Can't find .meta for magnets
Date: Sun, 21 Sep 2025 15:30:17 +0000
Message-ID: <444933.c3316068388@nixpkgs.nixlore.dev>
In-Reply-To: <444933@nixpkgs.nixlore.dev>
References: <444933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444933#issuecomment-3316068388
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey these settings are set by rtorrent and disabled by default. To enable them change the config to look something like this 

https://github.com/NixOS/nixpkgs/blob/b0ffc230a1d369d6c80d6b09b2eeb47ae8a2aa99/nixos/modules/services/torrent/rtorrent.nix#L134C1-L138C32

```
# Tracker-less torrent and UDP tracker support
# (conservative settings for 'private' trackers, change for 'public')
dht.mode.set = disable
protocol.pex.set = no
trackers.use_udp.set = no
```
