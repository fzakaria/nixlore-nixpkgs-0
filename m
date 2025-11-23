From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Sun, 23 Nov 2025 17:37:41 +0000
Message-ID: <454213.c3568183355@nixpkgs.nixlore.dev>
In-Reply-To: <454213@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#issuecomment-3568183355
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 would you mind taking another look at this?

IMO the behavior is now as it should be:

- by default, bento is served on `0.0.0.0:${port}`, firewall is closed, i.e. only reachable for the PC it's running on
- `openFirewall = true` makes bento available to anyone in the network at `<local ip>:${port}`
- the virtual host is something meaningful

All usecases should be satisfied by this:
- local users need to do nothing except enable the service;
- local-network users can open the firewall;
- and if someone wants to use nginx as the ssl-handling reverse proxy for serving this on a public domain, they can do so as they usually would, i.e. adding a virtualHost configuration which proxy-passes the request to 0.0.0.0:${port}
