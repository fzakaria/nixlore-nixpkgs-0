From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Fri, 26 Sep 2025 14:12:48 +0000
Message-ID: <444225.c3338920331@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3338920331
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks for your quick replies onnimonni.

Now that we have [duckdb and python3Packages.duckdb v1.4.0 building successfully](https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3338835832) I would request other reviewers to weigh in on the other packages that will be impacted. For context, it's clear there were quite a few in the last duckdb version bump

- #409698

Note that, following the scipp hash fix above in the thread, we've used `-p duckdb -p python312Packages.duckdb -p python313Packages.duckdb` on nixpkgs-review execution. I am now working on a more comprehensive execution of nixpkgs-review.

See below for the complete gh workflow execution command via [my fork of Defelo/nixpkgs-review-gha](https://github.com/cameronraysmith/nixpkgs-review-gha/tree/refs/heads/build-args) if anyone would like to replicate and/or expand package coverage vs `-P` exclusion (e.g. `-P python3Packages.folium` is an unrelated build failure #446376) together with a cache.

nixpkgs-review execution parameters

- [results](https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3338835832)
```sh
gh workflow run review.yml \
  --ref build-args \
  -f pr=444225 \
  -f x86_64-linux=true \
  -f aarch64-linux=true \
  -f x86_64-darwin=yes_sandbox_true \
  -f aarch64-darwin=yes_sandbox_true \
  -f extra-args="-p duckdb -p python312Packages.duckdb -p python313Packages.duckdb" \
  -f extra-build-args="--option extra-substituters https://cameronraysmith.cachix.org --option extra-trusted-public-keys cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=" \
  -f push-to-cache=true \
  -f post-result=true \
  -f on-success=nothing
```
It takes about 2 hours to get started with the duckdb builds in gha without a cache if you include x86_64-darwin or about 1 hour if you exclude it. The workflow `extra-build-args` that allows you to pull substitutes from my public cache where the duckdb packages have already built from this PR branch is currently only supported specifically from my fork [build-args](https://github.com/cameronraysmith/nixpkgs-review-gha/tree/refs/heads/build-args) branch, which you can fetch.
