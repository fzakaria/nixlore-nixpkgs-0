From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arti: 2.0.0 -> 2.1.0
Date: Tue, 03 Mar 2026 19:59:01 +0000
Message-ID: <496307.r3884751956@nixpkgs.nixlore.dev>
In-Reply-To: <496307@nixpkgs.nixlore.dev>
References: <496307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496307#pullrequestreview-3884751956
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ha, I was in the middle of building when I got the email :3. Built on x86_64-linux and aarch64-linux, tested on a mix of both.

Specifically, tested:
- With Tor Browser to connect to clearnet sites and onion services. (x86_64-linux)
  - command: `arti proxy -p 9150` and then `TOR_PROVIDER=none TOR_SOCKS_PORT=9150 tor-browser`
- `curl` with Arti as a SOCKS5 proxy for clearnet access (x86_64-linux)
  - command: `arti proxy -p 9052` and then `curl --socks5-hostname localhost:9052 https://check.torproject.org/api/ip`
- `curl` with Arti as a SOCKS5 proxy for onion service access (x86_64-linux)
  - command: `arti proxy -p 9052` and then `curl --socks5-hostname localhost:9052 http://2gzyxa5ihm7nsggfxnu52rck2vv4rvmdlkiu3zzui5du4xyclen53wid.onion/`
- Running a regular onion service (aarch64-linux)
- Running an onion service with restricted discovery/client authorization (aarch64-linux)

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
