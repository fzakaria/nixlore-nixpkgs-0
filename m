From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nebula: test IPv6 connectivity
Date: Mon, 08 Dec 2025 15:22:44 +0000
Message-ID: <468305.r3552610755@nixpkgs.nixlore.dev>
In-Reply-To: <468305@nixpkgs.nixlore.dev>
References: <468305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468305#pullrequestreview-3552610755
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test changes seem fine in and of themselves.

> It currently takes a couple minutes longer to run this. Maybe it isn't neccesary to always check that IPv4 as well as IPv6 is/isn't working.

There's no particular reason that the IPv4 and IPv6 pings need to happen serially, so if we can find a nice (and readable) way to parallelize them, that would get us the additional testing at no additional time cost. In fact, we have several blocks of pings in serial that each take at least 3 seconds, so we could make the test *faster* than before.

If these VMs always run on the same machine, we could also set a low timeout so the ping failures happen quickly, since we'd expect pinging on the same machine to be nigh-instant.

I don't have any idea how long the typical nixos test takes, so I don't know how egregious this additional duration is if we don't fix it.

> I currently don't think this test change should be backported since we then would have a change in test coverage.

Agreed.
