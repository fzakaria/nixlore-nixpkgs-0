From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] arti: 1.7.0 -> 1.9.0
Date: Tue, 03 Feb 2026 03:25:40 +0000
Message-ID: <486454.r3742722776@nixpkgs.nixlore.dev>
In-Reply-To: <486454@nixpkgs.nixlore.dev>
References: <486454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486454#pullrequestreview-3742722776
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on x86_64-linux and aarch64-linux, tested on x86_64-linux. Everything seems to work.

Tested:
- With Tor Browser to connect to clearnet sites and onion services.
  - command: `arti proxy -p 9150` and then `TOR_PROVIDER=none TOR_SOCKS_PORT=9150 tor-browser`
- `curl` with Arti as a SOCKS5 proxy for clearnet access
  - command: `arti proxy -p 9052` and then `curl --socks5-hostname localhost:9052 https://check.torproject.org/api/ip`
- `curl` with Arti as a SOCKS5 proxy for onion service access
  - command: `arti proxy -p 9052` and then `curl --socks5-hostname localhost:9052 http://2gzyxa5ihm7nsggfxnu52rck2vv4rvmdlkiu3zzui5du4xyclen53wid.onion/`

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
