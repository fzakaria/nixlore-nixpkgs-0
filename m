From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 13 Mar 2026 03:32:41 +0000
Message-ID: <478109.c4052329105@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-4052329105
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Limitations of containers
> [,..]
>     * Containers cannot run `setuid` wrappers.

some service modules now presume `setuid`, but can just use `runuser` in the container scenario instead.
[by adjusting that](https://github.com/applicative-systems/nixpkgs/compare/nixos-test-containers...KiaraGrouwstra:nixpkgs:runuser-wrappers) i managed to get the tests to run in containers for mastodon, while porting further such cases as well.

as such, once we get this nspawn testing in, we could perhaps try and start existing services to it as well.
