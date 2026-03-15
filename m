From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin: inherit arguments from texlive
Date: Sun, 15 Mar 2026 12:53:43 +0000
Message-ID: <499903.c4062932663@nixpkgs.nixlore.dev>
In-Reply-To: <499903@nixpkgs.nixlore.dev>
References: <499903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499903#issuecomment-4062932663
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we could just pass _all_ the TeXLive args to bin, given how this is used.

Yes, excellent idea. I have just done that, but still duplicated all the arguments in `bin.nix`, because I don't like `with args;`. It could bring undesired stuff into scope.

`newScope` is not worth it I think. If we had a sane `texlive` structure, yes, but here we don't gain much, you still wouldn't able to reach inside `texlive` and make overrides to e.g. the `texlive.bin.core` derivation.
