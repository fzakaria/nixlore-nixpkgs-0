From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider replacing ofborg with builds in GitHub Actions?
Date: Tue, 26 May 2026 17:42:07 +0000
Message-ID: <506749.c4547015922@nixpkgs.nixlore.dev>
In-Reply-To: <506749@nixpkgs.nixlore.dev>
References: <506749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506749#issuecomment-4547015922
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to point out that limiting just the rebuild count isn't really enough IMO, since a long build may hold a particular runner for quite some time and not release it until the build succeeds, fails, or bails out. In theory, this could stack up so high that it would put some jobs in the queue, which is definitely not what we want (this would put GHA in a situation somewhere near ofborg).

> Also, regarding the pool size: although it's big for Linux runners, I just want to point out that this pool is shared with important CI such as periodic-merge-* and nixpkgs-ci[bot]'s logic.

@MiniHarinn emilazy is already debating how to avoid large rebuilds. But additionally it seems you (and I almost as well) forgot that it at least sounded like this limit could be quite likely increased if we hit it or get close to it. To quote @emilazy:
> and in fact they specifically pointed out that if we run into the higher limits we can get in touch with them to see about getting them raised
