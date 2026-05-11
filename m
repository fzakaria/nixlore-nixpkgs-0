From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sm64coopdx: fails to connect to any servers
Date: Mon, 11 May 2026 17:37:22 +0000
Message-ID: <515678.c4423231785@nixpkgs.nixlore.dev>
In-Reply-To: <515678@nixpkgs.nixlore.dev>
References: <515678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515678#issuecomment-4423231785
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes so far from looking into this:

This seems to only be an issue when connecting to CoopNet servers (direct connection works fine)

I enabled debug output by setting:

```
debug_print true
debug_info true
debug_error true
```

in `~/.local/share/sm64ex-coop/sm64config.txt`, but even then there's nothing interesting in the logs. While on the connecting screen the logs end with

```
Mon May 11 10:45:12 2026 [-1] [INFO] discord_activity.c: no activities
Mon May 11 10:45:12 2026 [-1] [INFO] network.c: initialized
Mon May 11 10:45:12 2026 [-1] [INFO] coopnet.c: Join lobby
```

I'm guessing this probably requires unvendoring [coopnet](https://github.com/coop-deluxe/coopnet) and [libjuice](https://github.com/paullouisageneau/libjuice)
