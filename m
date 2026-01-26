From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: add support for more auth options
Date: Mon, 26 Jan 2026 08:49:03 +0000
Message-ID: <475735.c3798481923@nixpkgs.nixlore.dev>
In-Reply-To: <475735@nixpkgs.nixlore.dev>
References: <475735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475735#issuecomment-3798481923
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000,

I just need to do a bit more testing, but once I complete that I would appreciate if you were able to review this again when you have time. And sorry for the hassle. Let me explain...

I'm not sure how well you know Redis Sentinel, but unlike a regular Redis instance, a Sentinel rewrites the configuration file that it 'owns' in `/var/lib/redis-instancename/redis.conf` to store the Sentinel's ID, failover metadata, etc.

As you can imagine, this creates issues if our systemd pre-exec script writes some options to `/run/redis-instancename/nixos.conf` which are read from that file by the Sentinel instance on its first run, but then written back to the 'owned' Redis config under `/var/lib/` by Sentinel itself.

This works for the first run but on the first restart of the service, duplicates of some options now exist (the same configuration line exists in both config files), and in some cases this will prevent the service from starting.

```
Jan 26 18:53:40 dusty systemd[1]: Starting Redis Server - redis-sentinel...
Jan 26 18:53:40 dusty redis-server[265643]: *** FATAL CONFIG FILE ERROR (Version 8.0.6) ***
Jan 26 18:53:40 dusty redis-server[265643]: Reading the configuration file, at line 24
Jan 26 18:53:40 dusty redis-server[265643]: >>> 'sentinel monitor valkey-cluster 192.168.2.21 6379 2'
Jan 26 18:53:40 dusty redis-server[265643]: Duplicate master name.
Jan 26 18:53:40 dusty systemd[1]: redis-sentinel.service: Main process exited, code=exited, status=1/FAILURE
Jan 26 18:53:40 dusty systemd[1]: redis-sentinel.service: Failed with result 'exit-code'.
Jan 26 18:53:40 dusty systemd[1]: Failed to start Redis Server - redis-sentinel.
```

There were also potential issues of precedence, i.e. the `sentinel monitor` configuration must precede the `sentinel auth-user` and `sentinel auth-pass` lines, which made it impractical to specify the former via the module's `settings` option due to the order the configuration parts are read - i.e.

`/var/lib/redis-instancename/redis.conf` --includes--> `/run/redis-instancename/nixos.conf` --includes--> `/nix/store/xxx-instancename-prep-conf`.

Anything added to the module's `settings` are written to the file in the nix store, which I found to cause issues, e.g. the `auth-user` and `auth-pass` options failing due to Sentinel not yet having encountered the `sentinel monitor` option.

As a defence against this, the previous iteration required manual 'bootstrapping' of  the Redis Sentinel instance by configuring it without any auth, then logging in to it and configuring the Redis master and auth for it, which are then written out to the 'owned' config file in `/var/lib/`.

I have finessed the pre-exec startup script to now manage the `sentinel monitor`, `sentinel auth-user`, and `sentinel auth-pass` configuration lines in the 'owned' configuration in `/varlib/redis-instancename`. At service start, for each of these lines it will add it if it's not present or replace it if it already exists.

In order to enable initiating the Sentinel monitor directly via the configuration file, it was necessary to also add the `sentinelMasterHost` (hostname or IP) specifying the IP of the primary Redis node Sentinel will monitor, and the `sentinelMasterQuorum` (the minimum number of nodes that must be online in order for failover, i.e. to avoid split brain, etc).

I'll write another comment when I have completed my testing. If you have any questions in the meantime, feel free to ask me here.
