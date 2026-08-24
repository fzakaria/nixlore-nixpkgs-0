From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Mon, 24 Aug 2026 08:53:03 +0000
Message-ID: <487367.c5392868573@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5392868573
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@woile got it. Then let's try to get it done chunk by chunk.

As promised I published an option search for the current state: https://rafaelkr.github.io/nixos-search/wip-netbird-f7b59ee5/options

Unfortunately the NüschtOS Search lists options sorted by their string length, but searching for each chunk helps. Those filters are the most interesting ones where feedback for the option structure would be welcome:
- `s.n.s.management.idp` (embedded Dex IdP)
- `s.n.s.relay` (netbird-relay)
- `s.n.s.ingress` (extendable attrTag, search for `s.n.s.ingress.nginx` or `s.n.s.ingress.traefik` in particular)
- `services.netbird.server.reverseProxy` (netbird-proxy)

Also reading https://github.com/RafaelKr/nixpkgs/blob/f7b59ee5d7fb9a995c530a985dc6e3d65e894c67/nixos/modules/services/networking/netbird/server.md helps.

This is the config I currently use to run my 2 NixOS hosts: https://gist.github.com/RafaelKr/1e21a7cdf123ff08a546735b7d42c7e9

As told, this is only a sneak peek. So it is **not to be meant to run in production**, doing so is on your own risk.
I need to work through every commit again, clean up and polish things.

I'll be on vacation soon, so realistically I'll only get to work on it at mid to end september again.
@woile at https://github.com/NixOS/nixpkgs/pull/354032#issuecomment-5308979303 you offered to give a shot at implementing e.g. the relay. As I don't want to block the progress on this, you may want to do so. We could also move this discussion to e.g. a matrix room, so we don't flood this discussion further. If you like to do so you can hit me up at the same username I use on GitHub.

P.S. The `relay.nix` in my fork is still mostly the same version as the one introduced with this PR we're commenting on. I only improved some descriptions and made it compatible with my ingress pattern.
And I just noticed that this PR implemented `services.netbird.server.relay.openFirewall` in a way that would open up UDP 3478 required for STUN, but also TCP 33080 (relay port) which is not required when running behind the ingress reverse proxy. This may be splitted into `services.netbird.server.relay.openFirewall` for the TCP relay port and into `services.netbird.server.relay.stun.openFirewall` for the STUN UDP port.
