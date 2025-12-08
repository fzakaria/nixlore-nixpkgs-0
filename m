From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: unpin all dependencies
Date: Mon, 08 Dec 2025 03:07:25 +0000
Message-ID: <468577.r3549952895@nixpkgs.nixlore.dev>
In-Reply-To: <468577@nixpkgs.nixlore.dev>
References: <468577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468577#pullrequestreview-3549952895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't want this. Paperless often breaks when some exotic Django dependency, of the way to many it has, breaks and finding those issues is usually not easy as the breakage is usually in some totally unrelated place with no direct connection to the package it caused. 

Also the upstream developer is very unsupportive when not using their pinned dependencies and often just closes issues and pull requests that fix things outside of their supported version range.

We can unpin some core libraries like we do with brotli, I expect there to be very little room for breakage.

Also those pins usually uncover that we are using out of date django dependencies because either only paperless uses them or they are more or less unmaintained.

Also the PR you linked this to, gotenberg-client, is a good example why this is not a good idea: that is a library maintained by the upstream developer solely for paperless and he does not preserve backwards compatibility fully and usually it only makes sense to update it, when paperless requires it. Doing it early just creates work and has no point.

So this will probably make maintaining paperless 10 times as harder for me and I am not looking forward to that.
