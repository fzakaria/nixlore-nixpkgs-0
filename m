From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coredns: 1.13.2 -> 1.14.1
Date: Sat, 24 Jan 2026 10:34:55 +0000
Message-ID: <480354.c3794433030@nixpkgs.nixlore.dev>
In-Reply-To: <480354@nixpkgs.nixlore.dev>
References: <480354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480354#issuecomment-3794433030
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The builds and tests don't have access to the internet.

Sure not, but the sandbox still has a network namespace and e.g. if ipv6 is disabled in the kernel of the CI agent, the loopback interface in that netns will not have `::1` and any attempt to setup an ipv6 listening socket will fail.

The ipv6 case is just an example. I have no idea why these tests fail on Hydra and not on my machine, but imho, it's a unittest impurity to have tests that depend on tcp sockets at all - even though it's just on loopback.
