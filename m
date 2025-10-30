From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 23:25:39 +0000
Message-ID: <456928.c3470695185@nixpkgs.nixlore.dev>
In-Reply-To: <456928@nixpkgs.nixlore.dev>
References: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3470695185
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is expected. You'd need to run with `--show-trace --trace-verbose` to see them.

Over the last few years there's been at least three attempts at producing better diagnostic messages for packages by implementing https://github.com/NixOS/rfcs/pull/127 to some degree:

- #177272
- #338267
- #456908 (introduced yesterday as a potential short-term fix) 

`brokenAssertions` was born out of my frustration with the incredibly bad experience of trying to figure out which sub-expression of the boolean that is `meta.broken` is making me miserable and watching Problems implementations stall. It exists in-tree because it is a non-invasive change localized to a handful of package expressions I maintain and interact with daily; anything else would have stalled or been bike-shedded to death.

It's incredibly limited in scope and meant mostly for me. I'd use one of the problem implementations in a heartbeat if I could -- `brokenAssertions` was based on them and the NixOS module system! But I can't, so instead I use `brokenAssertions`. I try to use it only within the CUDA package set. It only logs when `--trace-verbose` is used because otherwise people get irritated seeing evaluation warnings.
