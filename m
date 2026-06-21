From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Sun, 21 Jun 2026 15:44:43 +0000
Message-ID: <528074.c4762476523@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#issuecomment-4762476523
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We found a nice solution, have it here working. Bootstrap chain builds 1 bootstrap llvm that is shared on the chain. final compiler is system linked.

But what if mrustc falls behind again(as it has done in the past between updates to support new versions), and then multiple versions of LLVM are required? That's the issue I'm trying to solve here. It may not be a problem now, but let's consider what happened pre-1.90 support in mrustc. we'd be bootstrapping from 20 rust versions ago to get from mrustc to rustc 1.74 [bootstrap chain here] to rustc 1.94(the last version released before mrustc supported 1.90, iirc). How many versions of LLVM would we need to support, how supported are those releases, and what impact does that have on LLVM maintainance in nixpkgs? That's the question I want to understand the answer to. We can't maintain things based on what the ideal scenario is, we have to do it based on what happens in the real world. And what's happened so far is that we have to bootstrap for a long time to get from mrustc to modern rustc.

Also, I noticed that your system has 32 cores/64 threads and 220 GB of ram. I feel that isn't representative of most nixpkgs contributors' setups, and therefore your builds are much faster than I, for instance would see. I tested and mrustc takes more than twice as long to build for me, and extrapolating that means about 4 hours at minimum to bootstrap fully, with no guarantees it doesn't go longer, and that only gets worse with new rustc versions being released. Plus, you don't get nearly that many resources in Hydra or in GHA, so builds will take even longer there. I'm worried we'd end up delaying channels, even on critical updates, by 6+ hours on this chain alone, considering how rust is becoming integrated into many pieces of software like the Linux Kernel, git, etc.

Also, to be clear: Despite how many concerns I have, I do want to see an approach like this in nixpkgs. I heavily dislike binary bootstraps, and I think having a full source bootstrap is good. But there's still a lot of unanswered questions and concerns I have before I'd consider merging something like this.
