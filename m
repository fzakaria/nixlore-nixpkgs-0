From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: portmaster: Split Tunnel Issues
Date: Mon, 24 Aug 2026 09:27:30 +0000
Message-ID: <553152.c5393254479@nixpkgs.nixlore.dev>
In-Reply-To: <553152@nixpkgs.nixlore.dev>
References: <553152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553152#issuecomment-5393254479
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the logs and screenshots.

I found the root cause, and I've reproduced it locally with a ten-line script. It's an upstream Portmaster bug, your config is fine and the packaging is not involved.

TLDR: Split tunneling redirects traffic into a local proxy, and that proxy tracks UDP only by the socket's source ip:port. The first destination a socket contacts becomes "the" session, and every later packet from that socket is forwarded to that first destination, no matter where it was actually addressed. On top of that, the replies that do come back are delivered from the proxy's own address instead of the server's, so applications that check who they're talking to (games do) throw them away.

Workaround for now would be to turn off Split Tunnel for the game or for Steam in its app settings, so it just goes through the VPN.

I've filed this upstream with a more thorough analysis and a minimal repro: https://github.com/safing/portmaster/issues/2240. I'll leave this issue open until it's fixed there.
