From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchFromGitProvider: init with `<pkg>.overrideAttrs` that dynamically switch fetchers
Date: Mon, 17 Aug 2026 20:25:08 +0000
Message-ID: <462034.c5319840902@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034#issuecomment-5319840902
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While gc.heapSize still has a 1.7% increase, the CPU time change is now negligible.

As you noticed later, cpuTime is extremely untrustworthy. I have some WIP work to replace it on the nixpkgs end with a `perf` counter. The non-timing stats are the deterministic ones that should be optimized for.

As it stand, this is still a massive stats regression for what seems to be little gain, unless I'm missing something.
