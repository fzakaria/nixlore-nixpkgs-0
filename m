From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: set CC env variable in wrapper
Date: Sun, 21 Sep 2025 02:22:18 +0000
Message-ID: <442368.c3315443734@nixpkgs.nixlore.dev>
In-Reply-To: <442368@nixpkgs.nixlore.dev>
References: <442368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442368#issuecomment-3315443734
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it works for the most basic cases but certainly won’t work when you have e.g. external dependencies, which I figure is the common case for cgo. (Though maybe the most common case is just NSS from libc?)
> 
> I’m basically ambivalent about whether to do this or not modulo the cross issue.

I understand the desire to make operations like `go get` easier to work. 
But I am also a wondering if this is not a disservice to users that install globally as they are used to from other package managers and end up with hard to understand errors because other fundamental flags like NIX_CFLAGS_COMPILE or NIX_LDFLAGS are not set.
As of today if someone runs go and sees that it's missing gcc, there are more likely to run `nix-shell -p gcc` and get something closer to a correct build environment. Especially when they have to repeat this command to also get libraries they want to link with.

So in conclusion what is our strategy to guide users here to do the right thing?
