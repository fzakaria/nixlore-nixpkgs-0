From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Wed, 24 Sep 2025 16:56:47 +0000
Message-ID: <440943.c3329866506@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3329866506
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could add a simple guard `builtins.stringLength str < maxReasonableLength` that would short circuit the issue (https://github.com/NixOS/nix/issues/2147) and save computation time.

I also experienced this regex issue around ~2023 with large strings. But i think independently if this is revolved now, it might be a good idea to skip any regex computations if the string is logically too long already.
