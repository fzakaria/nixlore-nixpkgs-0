From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] prosody: 0.12.4 -> 13.0.2, fix nixos test
Date: Sat, 02 Aug 2025 13:13:09 +0000
Message-ID: <429967.c3146495011@nixpkgs.nixlore.dev>
In-Reply-To: <429967@nixpkgs.nixlore.dev>
References: <429967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429967#issuecomment-3146495011
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue:
You should either
- `cp` the original config file to `$out` in line 949
or
- return the originial config in the `then` branch below line 950 here 
https://github.com/NixOS/nixpkgs/blob/777f0b193c19730d0163a96af3b0d9808f6a4cbd/nixos/modules/services/networking/prosody.nix#L941-L952
