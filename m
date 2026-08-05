From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/transmission: doesn't listen for local peer discovery on IPv4
Date: Wed, 05 Aug 2026 16:26:37 +0000
Message-ID: <549497.c5194446784@nixpkgs.nixlore.dev>
In-Reply-To: <549497@nixpkgs.nixlore.dev>
References: <549497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549497#issuecomment-5194446784
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disregard my question. `network-online.target` is ordered `After=network.target` so I expect that an order `After=network-online.target` is sufficient as you described. Furthermore, [upstream transmission](https://github.com/transmission/transmission/blob/1d433cddca2190e1511cb03c0b19814f3829610c/daemon/transmission-daemon.service.in) seems to only depend and order on `network-online.target`, so that's probably correct.

I'm working on the PR now.
