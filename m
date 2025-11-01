From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: fix building, update 4.6.0 -> 4.6.2
Date: Sat, 01 Nov 2025 16:17:34 +0000
Message-ID: <456881.c3476526277@nixpkgs.nixlore.dev>
In-Reply-To: <456881@nixpkgs.nixlore.dev>
References: <456881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456881#issuecomment-3476526277
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @prusnak If the vulnerable code is not actually used, can this be solved in the long run by factoring out the verify part of `python-ecdsa` to a new package and updating the affected plugins to use that safe package? Or is it easier just to switch the plugins to the Python package `cryptography` which Electrum itself uses?

Yes, that is what I am doing in trezor upstream package (switching to cryptography). But it takes time until all dependencies are fixed.

I am just lowkey complaining that issuing a CVE for ecdsa side-channel was stupid because it affects many projects for no good reason (many projects just use verify part of ecdsa, not signing).

Making a ecdsa-verify drop-in replacement might be a good idea for these projects, but I already have lots on my plate and would rather work on fixing my packages to use cryptography instead of introducing new package I would need to maintain forever.
