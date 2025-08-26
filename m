From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Tue, 26 Aug 2025 18:58:45 +0000
Message-ID: <437208.c3225368206@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3225368206
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like, just for a sense of scale: a `staging` cycle rebuilds ~250k jobs; kernel updates rebuild maybe ~8k in total between the two platforms once you take into account NixOS tests? https://github.com/NixOS/nixpkgs/pull/435344 is counted as 1245 rebuilds without the tests. The NixOS test jobs are among the more expensive ones to build, so we do want to keep batching them, but it’s not a huge amount of jobs in absolute terms at the relevant frequency. Punting stuff with >1k rebuilds to `staging` helps keep the average rebuilds down on the channel jobs, but the defined kernel workflow also does that; it’s just too easy to accidentally break it currently, and too much manual effort to keep track of PRs. Especially for test driver PRs – you don’t expect an update to `ruff` to have to get batched with a bunch of kernel updates when CI tells you it barely rebuilds anything.
