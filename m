From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.linkedLists: init
Date: Fri, 14 Nov 2025 15:22:41 +0000
Message-ID: <452088.c3533270273@nixpkgs.nixlore.dev>
In-Reply-To: <452088@nixpkgs.nixlore.dev>
References: <452088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452088#issuecomment-3533270273
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> attribute sets are fairly expensive

I would prefer to make attrsets about equally inexpensive, which I feel more positive is achievable considering recent Nix contributor activity.

Similarly, I would like the lists in Nix to ultimately be more clever, because these aren't really things that should be the concern of Nix expressions.
- "What type of list should I use" should virtually never be a question if you're doing packaging and configuration.
- The interpreter isn't constrained by the purely functional programming model and could more easily implement other data structures, e.g. arrays up to a certain size and then a switch to whichever data structure proves best for our use cases.

> Scott encoding of lists

That's worth a try, but also harder for contributors to understand as opposed to a cons that's expressed as a straightforward data type.
For the purpose of avoiding stack overflows on current Nix implementations I'm not sure whether Scott encoding helps or not. The reliance on function calls makes me suspicious, but I could be wrong, or maybe they could serve a purpose in part of the data structure or operations somehow. I haven't looked deeply into this.
