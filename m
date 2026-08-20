From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i2pd: fix config check for yggdrasil-only setups
Date: Thu, 20 Aug 2026 09:54:30 +0000
Message-ID: <554625.c5354313281@nixpkgs.nixlore.dev>
In-Reply-To: <554625@nixpkgs.nixlore.dev>
References: <554625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554625#issuecomment-5354313281
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the issue. If neither ntcp, nor ssu are enabled, nor there's a local yggdrasil address (which counts as ntcp), the daemon bails with "Failed to start Transports". I think it happens [here](https://github.com/PurpleI2P/i2pd/blob/c42051f6b3c482a33be72d92fb05e7ec752f8e06/libi2pd/Transports.cpp#L1616-L1652).

Changes in the module look fine. Force enabling either ntcp or ssu should be sufficient to avoid the issue. And the nix itself can catch any misspellings in true/false, so probably no loss in coverage either.
