From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Mon, 22 Jun 2026 11:15:51 +0000
Message-ID: <525323.c4767681494@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4767681494
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also didn't noticed that an update of dune to 3.23 was already merged.

@vbgl says that consumers can use more recent version of dune than dependencies. In that case, we could try the following plan:

1. Add new top-level `dune_3_24`.
2. Notify maintainers asking them to update from `dune` to `dune_3_24`. Generate acyclic graph of all packges using dune. Notify maintainers in a topologically sorted order. I.e. we only notify maintainers when all referrers of their package in nixpkgs has already been updated to dune 3.24.
