From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: warn when command exits but stdout stays open
Date: Mon, 22 Dec 2025 14:41:51 +0000
Message-ID: <471141.c3682362541@nixpkgs.nixlore.dev>
In-Reply-To: <471141@nixpkgs.nixlore.dev>
References: <471141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471141#issuecomment-3682362541
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In a way, but the interface is "any bash statement" and it's not unreasonable to expect it to exit when the statement exits.

I mean, there's a direct contradiction between "awaiting statement exit" and "getting stdout from `Machine.execute`" and that's where I'd expect people to test which is true (or check the manual). That's my reasoning for being surprised that this is much of an issue, but apparently it is.

> this in a language like python and/or turn the backdoor into a more structured protocol and whatnot

This is at least what I'd prefer, yes.

Considering that we use AF_VSOCK already for SSH in debug scenarios and https://github.com/NixOS/nixpkgs/pull/453305 gets rid of the downsides of having AF_VSOCK on the host-side, I wanted to see if it somehow makes sense to just use this approach for all of the communication instead of `backdoor.service` (motivations being mostly less code for us to maintain and a single backdoor implementation). When I experiment with this, I'll also take a look at how to deal with that problem.

That being said, this is nothing I actively plan, so if anybody wants to do some research on that end before me, feel free!
