From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/i2pd: torrent tunnel type
Date: Fri, 02 Oct 2026 13:47:47 +0000
Message-ID: <569458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569458
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

next version of i2pd will have builtin torrent client.

it can be used now, if i2pd is build from current master (as i understand new makeFlag `TORRENTS=yes` is needed - https://github.com/PurpleI2P/i2pd/blob/bebf333f03420c4bd6ac0610171a2dd2b693dfa3/Makefile.linux#L59-L61).

dev described its current state like this:
> its almost done, everything is working, and I'm fixing various bugs

and its enabled via tunnel of type `torrent` (https://github.com/PurpleI2P/i2pd/blob/bebf333f03420c4bd6ac0610171a2dd2b693dfa3/libi2pd_client/ClientContext.h#L47), like this:

```ini
[torrent]
type = torrent
torrentsdir = /var/lib/i2pd/torrent
rpcport = 9191 # transmission rpc
```

this is not documented yet, but here is source code fragment that i suppose declares config option names: https://github.com/PurpleI2P/i2pd/blob/bebf333f03420c4bd6ac0610171a2dd2b693dfa3/libi2pd_client/ClientContext.h#L77-L84

config options handling (contains info about default values and what is mandatory and what is optional) - https://github.com/PurpleI2P/i2pd/blob/bebf333f03420c4bd6ac0610171a2dd2b693dfa3/libi2pd_client/ClientContext.cpp#L1043-L1048

module in its current state does not allow to create such tunnel, i tried to do it like this:
```nix
clientTunnels.torrent = rec {
  type = "torrent";
  keys = "transient-torrent";
  torrentsdir = "/var/lib/i2pd/torrent";
  rpcport = 9191;
  destination = ""; # mandatory in module, but its not needed for torrent tunnel
  port = rpcport; # mandatory in module, but its not needed for torrent tunnel 
};
```

but generated config looks like this:

```ini
[client-torrent]
destination = 
keys = transient-torrent
port = 9191
rpcport = 9191
torrentsdir = /var/lib/i2pd/torrent
type = client
```

so the `type` field value that i specified is ignored and got overridden by module

this feature (torrent client) is very important (torrent is considered main way to distribute files with reasonable transfer speed), so i think module should allow users to use it

i understand that no release version of i2pd as of now have it, so i am creating this issue kinda "ahead of time"

### Notify maintainers

@N4CH723HR3R
@one-d-wide

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569458
