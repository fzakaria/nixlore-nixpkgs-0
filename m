From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Mon, 12 Jan 2026 15:05:21 +0000
Message-ID: <458881.r3651207774@nixpkgs.nixlore.dev>
In-Reply-To: <458881@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#pullrequestreview-3651207774
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have concerns with how often we'll end up rebuilding rust projects & those which depend on them.

At the very least we'll want a sensible policy around DB updates to reduce builder churn. Rust builds are known to be slow & doing a lot more rebuilds wouldn't be great.

Also I understand having the audit default to silently fail but it does mean any audit results are going to be hidden in build logs & not surfaced to most maintainers.
IMO having more frequent and actively addressed checking with [`nixpkgs-crate-holes`](https://code.tvl.fyi/tree/users/sterni/nixpkgs-crate-holes) would be more productive https://github.com/NixOS/nixpkgs/issues/141368
I'm open to counter arguments but being upfront it'll be hard to change my opinion.
