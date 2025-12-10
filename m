From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamma-launcher: 2.5 -> 2.6
Date: Wed, 10 Dec 2025 20:04:33 +0000
Message-ID: <469424.c3638756653@nixpkgs.nixlore.dev>
In-Reply-To: <469424@nixpkgs.nixlore.dev>
References: <469424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469424#issuecomment-3638756653
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears they're using unrar as well. Should that be enabled in this package?

~~Not sure, I know libunrar is a dependency for the `python-unrar` package we have as a dependency currently but I was looking at the docs and it almost sounds like it [shouldn't be needed or used](https://github.com/Mord3rca/gamma-launcher/blob/c3b8234525d1b75ef54912eeb34230058b7670b7/CONTRIBUTING.md#but-why-not-python-unrar) but one of the check phases fails to import the `unrar` python module if its removed.~~

~~I don't think adding it would hurt, not sure *where* it would need to go though.~~ EDIT: actually looking at it, I think that documentation should actually be referring to the [rarfile](https://pypi.org/project/rarfile) project as the thing to avoid, because while it doesn't require libunrar, it is really slow. [python-unrar](https://pypi.org/project/unrar/) is the current implementation that requires libunrar, so this package shouldn't need libunrar/unrar as an input because the `python-unrar` dependency already has it.
