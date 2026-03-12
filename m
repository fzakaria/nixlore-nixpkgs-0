From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Thu, 12 Mar 2026 02:28:29 +0000
Message-ID: <470035.c4043467313@nixpkgs.nixlore.dev>
In-Reply-To: <470035@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#issuecomment-4043467313
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The core changes needed are mostly the PRs by sarnex from https://github.com/intel/llvm/issues/19635.
These do not seem to have been merged into 6.3.0 (their main `sycl` branch and releases seem to be rather divergent).

These changes affect the way dependencies are looked up and thus change the derivation quite a bit.

I suppose I could cherry pick the specific PRs ontop of a release?

Tangentially; as UMF recently got a new release (#493489) and as did L0, I could update this to a newer unstable version now. Though it seems the bleeding edge currently breaks some builds (e.g. due to them removing `syclcompat`)

But either way, merging is blocked on RossComputerGuy at the moment (see the comment chain from the review above, I wrote a small breakdown yesterday regarding some issues with the requested changes)
