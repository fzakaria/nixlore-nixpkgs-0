From: "cardboardcpu" <cardboardcpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upower: fails to hibernate system under (default) strict systemd sandboxing
Date: Thu, 15 Jan 2026 07:41:15 +0000
Message-ID: <447589.c3753273793@nixpkgs.nixlore.dev>
In-Reply-To: <447589@nixpkgs.nixlore.dev>
References: <447589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447589#issuecomment-3753273793
X-GitHub-Login: cardboardcpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well at least this explains my laptop dying… 

> Upower needs to talk to systemd logind to actually execute the hibernation so I suspect there is path that isn't writable that should be.

~~At a cursory glance, `PrivateTmp=true` might be the culprit here since it mounts a tmpfs over `$XDG_RUNTIME_DIR` which _might_ block access to critical sockets.~~ ( Nvm, I was thinking on other directive).

You could try using `BindMounts=` to make the relevant sockets accesibile like `%t/bus` etc.

And regarding `ProtectSystem=strict`, are you sure that one is also causing problems? It does not usually break things in NixOS since we're already weird enough. 😅

The plottwist is that we're actually using [upstream's unit file](https://gitlab.freedesktop.org/upower/upower/-/blob/master/src/upower.service.in). Those hardening settings are not our doing.

_(I would love to have tested this intead just yapping but it's the best I can manage now)_.
