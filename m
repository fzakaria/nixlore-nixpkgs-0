From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: portmaster: Split Tunnel Issues
Date: Sun, 23 Aug 2026 15:00:21 +0000
Message-ID: <553152.c5386661059@nixpkgs.nixlore.dev>
In-Reply-To: <553152@nixpkgs.nixlore.dev>
References: <553152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553152#issuecomment-5386661059
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed report.

Your config looks correct. `"splittun/use" = true` in the global settings block is the fallback for every app, so the Steam/Proton children should inherit it. I don't think it's a misconfiguration on your side.

But I think this is an upstream Portmaster bug rather than a packaging or module issue. I think in Portmaster Split tunneling works by redirecting connections to a local proxy, and that proxy keys its session table on source IP:port only, never the destination. TCP is fine because each connection gets its own source port. From how I understand the code one UDP socket talking to many peers collapses into a single session, so the later destinations get dropped or sent to the wrong place. Games do exactly that, which would explain why the overlay tunnels fine but matchmaking doesn't.

Could you grab debug logs so I can confirm it? Add this to services.portmaster.settings:

`"core/log/level" = "debug"`;

Rebuild, run sudo systemctl restart portmaster, then reproduce. Portmaster logs to files rather than the journal, so:

```sudo ls -lt /var/lib/portmaster/logs/```

If it's easy, two other things would help. The reason shown for the game's failed connections in the Network Monitor (a screenshot is fine, some reasons never make it into the log file), and the output of `ip -br addr show eno1`.

Please don't paste the raw log here, since it has all the domains and IPs you connected to in it. You can send it to  contact(at)witteshadovv.dev instead and I'll pull out just the relevant bits.

If it checks out, I'll raise it at `safing/portmaster` and link it back here if that is alright with you
