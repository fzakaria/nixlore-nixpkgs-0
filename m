From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamma-launcher: 2.5 -> 2.6
Date: Wed, 10 Dec 2025 22:40:23 +0000
Message-ID: <469424.c3639248266@nixpkgs.nixlore.dev>
In-Reply-To: <469424@nixpkgs.nixlore.dev>
References: <469424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469424#issuecomment-3639248266
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: actually looking at it, I think that documentation should actually be referring to the [rarfile](https://pypi.org/project/rarfile) project as the thing to avoid, because while it doesn't require libunrar, it is really slow. [python-unrar](https://pypi.org/project/unrar/) is the current implementation that requires libunrar, so this package shouldn't need libunrar/unrar as an input because the `python-unrar` dependency already has it.

Yeah, I verified with upstream at Mord3rca/gamma-launcher#261 and this is the case, so I think this is good to go as is, since the only thing using `libunrar` is `python-unrar` which already has the library path set to use nixpkgs's `unrar` package
