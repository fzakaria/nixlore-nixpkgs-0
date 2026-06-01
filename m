From: "shichirouji21" <shichirouji21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] repoconductor, himitsu-bako: init
Date: Mon, 01 Jun 2026 10:41:36 +0000
Message-ID: <525584.c4591813334@nixpkgs.nixlore.dev>
In-Reply-To: <525584@nixpkgs.nixlore.dev>
References: <525584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525584#issuecomment-4591813334
X-GitHub-Login: shichirouji21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update on CI flakiness:

The original `Lint / nixpkgs-vet` cancellation that initially blocked this PR has resolved itself; `nixpkgs-vet` is green on the latest run. However, on three separate runs the CI keeps hitting GitHub's ubuntu-24.04-arm hosted runner pool getting a shutdown signal mid-job, e.g.:

```
error: interrupted by the user
##[error]The runner has received a shutdown signal. This can happen when the runner service is stopped, or a manually started runner is canceled.
##[error]The operation was canceled.
```

On the most recent run [26749472907](https://github.com/NixOS/nixpkgs/actions/runs/26749472907) this killed `Lint / treefmt`, `Lint / parse`, and `Eval / aarch64-darwin` within ~30s of each other (10:31:43–10:32:00 UTC), all on `ubuntu-24.04-arm` runners. Every other build/eval/lint job is green and the package contents have been stable across runs.

Since I don't have rerun permissions on this repo, could a maintainer please rerun the failed jobs once the ARM runner pool is healthy? Happy to push another retrigger if preferred.
