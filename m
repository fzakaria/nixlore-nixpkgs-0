From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/zram: `zramSwap.memoryMax` accepts value max at 50% of memory
Date: Tue, 19 Aug 2025 16:47:02 +0000
Message-ID: <435031.c3201478454@nixpkgs.nixlore.dev>
In-Reply-To: <435031@nixpkgs.nixlore.dev>
References: <435031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435031#issuecomment-3201478454
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it takes the smaller of `memoryPercent` and `memoryMax`: https://github.com/NixOS/nixpkgs/blob/fbcf476f790d8a217c3eab4e12033dc4a0f6d23c/nixos/modules/config/zram.nix#L136. That’s probably not correct.

Additionally, `memoryMax’ is a Nix `int`, so keep in mind you’re limited to the range of an `int64` (which your example value exceeds).
