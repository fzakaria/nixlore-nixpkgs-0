From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/zram: `zramSwap.memoryMax` accepts value max at 50% of memory
Date: Wed, 27 Aug 2025 04:19:11 +0000
Message-ID: <435031.c3226685548@nixpkgs.nixlore.dev>
In-Reply-To: <435031@nixpkgs.nixlore.dev>
References: <435031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435031#issuecomment-3226685548
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like it takes the smaller of `memoryPercent` and `memoryMax`:
> 
> [nixpkgs/nixos/modules/config/zram.nix](https://github.com/NixOS/nixpkgs/blob/fbcf476f790d8a217c3eab4e12033dc4a0f6d23c/nixos/modules/config/zram.nix#L136)
> 
> Line 136 in [fbcf476](/NixOS/nixpkgs/commit/fbcf476f790d8a217c3eab4e12033dc4a0f6d23c)
>  if cfg.memoryMax != null then "min(${size}, ${toString cfg.memoryMax} / 1024 / 1024)" else size; 
> . That’s probably not correct.
> 
> Additionally, `memoryMax’ is a Nix `int`, so keep in mind you’re limited to the range of an `int64` (which your example value exceeds).

I think it could be solved if there is a way of determining if option (`memoryPercent`) has value defined by option itself. I mean that if we can 100% distinguish when value 50 is set because user set it or because it is default and so we now that user didn't touch this variable. In this case I think it should be trivially solvable because if user didn't touch it just treat it as int64 max value. Though I know nix lang bad
