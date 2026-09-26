From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitMinimal: add rust support
Date: Sat, 26 Sep 2026 09:36:38 +0000
Message-ID: <566516.c5845104796@nixpkgs.nixlore.dev>
In-Reply-To: <566516@nixpkgs.nixlore.dev>
References: <566516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566516#issuecomment-5845104796
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A thought I'm writing down now, because I keep having it then forgetting to do anything with it...

I can see three approaches here:

1. Make Git part of the Rust bootstrap process in one way or another. That's the approach taken in this PR, although there are almost certainly different ways of managing the specifics.
2. Rearrange the Rust bootstrap process so that we get everything we need to build Git (which I _think_ doesn't inherently include `cargo-auditable`), then build `gitMinimal`, then build `cargo-auditable`. This seems like it should be technically possible, but I don't have nearly a good enough understanding of the Rust bootstrap process to know how difficult it would be and whether it would be preferable to the previous approach.
3. Redesign `cargo-auditable` so it doesn't depend on `gitMinimal`. My guess is that this would be difficult or impossible, but I know sufficiently little about the Rust ecosystem that I have incredibly little confidence in that guess.

TL;DR: there is definitely a problem, this PR is _a_ way to solve the problem, and it's the way that was most accessible to me to write, but I'm very happy to take completely different approaches.
