From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iocaine: incorrect sandboxing logic
Date: Wed, 30 Sep 2026 00:47:11 +0000
Message-ID: <568370.c5901849064@nixpkgs.nixlore.dev>
In-Reply-To: <568370@nixpkgs.nixlore.dev>
References: <568370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568370#issuecomment-5901849064
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you sure that's related to this? the check only restricts those on a path (`hasPrefix "/"`) and I've been running this kind of configuration on my system for months now with no issues: https://git.poz.pet/poz/niksos/src/commit/755de63d/hosts/szparag/services/forgejo.nix#L113-L117 (`host = 127.0.0.1; iocainePort = 4923;`)

We are reasonably sure, yes. Per the systemd documentation for `RestrictAddressFamilies`:

> Restricts  the  set  of  socket  address families accessible to the processes of this unit. Takes "none", or a space-separated list of address family names to allow-list, such as AF_UNIX, AF_INET or AF_INET6, see address_families(7) for all possible options. When "none" is specified, then all address families will be denied. When  prefixed  with  "~"  the listed address families will be applied as deny list, otherwise as allow list.

So basically, the check doesn't "restrict"; it applies an allow-list. And since `hasPrefix "/"` doesn't evaluate to `true` when the address is `127.0.0.1:12345`, it doesn't apply the allow-list for `AF_INET`, leading to failure from Iocaine. That's... odd that it works for you, but we had to apply those allow-list options to the systemd unit manually when updating the system recently: https://github.com/KFearsoff/NixOS-config/commit/b3d0d162ec2403e8b2a09d9f4251731ae96af79f

> I'm not a networking expert but as I understand from the module and your issue, unix sockets are the preferred method when binding on the same machine as the service it's running on - aren't there still use cases where binding to an IP address would be better?

Unix sockets *should* be better, because they don't take up a port on the host, but hm... Although this case is somewhat exotic, we can picture a case where binding to some interface's IP address is desired, or to `0.0.0.0` (such as when proxying traffic from another node towards Iocaine, or putting it in NixOS container).

> I don't know if warning if any addresses are present would be a good thing

Honestly, us neither! We never even used Unix domain sockets or abstract sockets yet, just binding everything to localhost lol. We'd probably do no warnings, and maybe just carefully nudge towards sockets in the option examples.

> I'll fix this, thank you!!

<3
