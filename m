From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Sun, 17 Aug 2025 23:52:18 +0000
Message-ID: <434360.c3194737139@nixpkgs.nixlore.dev>
In-Reply-To: <434360@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#issuecomment-3194737139
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @lorenzleutgeb, thanks for the feedback! I applied the change you suggested and removed the default value for `seed`.

Regarding the name, let's assume we eventually want to add another implementation which starts a node itself and thus doesn't require a seed. I think we could simply use the same `fetchFromRadicle` fetcher in both cases: If the `seed` parameter is set, the `fetchgit` implementation is used to fetch the repo via the `radicle-httpd` instance on the specified `seed`. And if `seed` is `null` (which could also be the default value), the implementation using `radicle-node` is used. This would be similar to what other fetchers like `fetchFromGitHub` do, which use different implementations (`fetchgit` vs. `fetchzip`) depending on their arguments. That's just an idea though, I will of course change the name of this fetcher implementation, if we decide not to do that.
