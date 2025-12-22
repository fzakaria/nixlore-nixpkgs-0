From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: Add more lockdown options
Date: Mon, 22 Dec 2025 11:00:21 +0000
Message-ID: <471670.c3681575901@nixpkgs.nixlore.dev>
In-Reply-To: <471670@nixpkgs.nixlore.dev>
References: <471670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471670#issuecomment-3681575901
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i removed

- `MemoryDenyWriteExecute = true;` (might break compression plugins that rely on cgo e.g. https://github.com/dunglas/caddy-cbrotli)
- `RestrictNamespaces = true;` (might break caddy tailscale interop)
- `ProtectSystem = "strict";` (might break caching plugins or plugins that need write access to a directory not specified in read write directory e.g. souin badger: https://github.com/search?q=repo%3Adgraph-io%2Fbadger+DefaultOptions+%2Ftmp%2Fbadger&type=code, certmagic with custom storage location)

everything seem to work

edit: i waited for a bit and they coredumped again...  maybe its smth else
