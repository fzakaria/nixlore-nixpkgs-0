From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider replacing ofborg with builds in GitHub Actions?
Date: Fri, 15 May 2026 06:22:01 +0000
Message-ID: <506749.c4457456896@nixpkgs.nixlore.dev>
In-Reply-To: <506749@nixpkgs.nixlore.dev>
References: <506749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506749#issuecomment-4457456896
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to point out that limiting just the rebuild count isn't really enough IMO, since a long build may hold a particular runner for quite some time and not release it until the build succeeds, fails, or bails out. In theory, this could stack up so high that it would put some jobs in the queue, which is definitely not what we want (this would put GHA in a situation somewhere near ofborg).

Also, regarding the pool size: although it's big for Linux runners, I just want to point out that this pool is shared with important CI such as `periodic-merge-*` and `nixpkgs-ci[bot]`'s logic.

IMO, making this an opt-in option would be nicer on the infrastructure side. Invoking the CI in a manner somewhat similar to `@NixOS/nixpkgs-merge-bot merge` would be nice, but this would also mean giving up the blocking ability.

It's not that we have a massive influx of large-build PRs every day, but I think we should at least consider this limitation while we can.
