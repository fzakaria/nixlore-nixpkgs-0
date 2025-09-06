From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 15:05:31 +0000
Message-ID: <440271.c3262364424@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3262364424
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would prefer not to break master if we can avoid it.

To be clear, if we ignore 8.10 and 9.0 on AArch64 (which could be resolved by just merging their drops to `master` beforehand), then the `opt(1)` bootstrap change for the AArch64 9.0.2 binary → 9.4 path would regress zero Hydra jobs from the main release jobset – it’s only GHC cross to architectures lacking NCG that would be marked broken for the duration of one `staging` or `haskell-updates` cycle. Everything built by Hydra, including 9.4 on AArch64, `pkgsStatic`, etc., would continue to work.

Would you still prefer to go via `staging`, given that? I can split up the PR for sure, but It feels a little awkward to send the very‐low‐rebuilds bootstrap change to `staging`, especially when that is the one that would unblock the drops on `master`.
