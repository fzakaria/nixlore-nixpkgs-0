From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Thu, 15 Jan 2026 18:10:47 +0000
Message-ID: <480395.c3756210138@nixpkgs.nixlore.dev>
In-Reply-To: <480395@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#issuecomment-3756210138
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you give us a sense of the performance differential, @dyegoaurelio and @MattSturgeon?

The `versions` job only runs on PRs that touch `ci/pinned.json`, so performance isn't _too_ critical. Normal PRs are not affected at all.

I'm not sure what metrics you're interested in. You can see it running "for real" in https://github.com/NixOS/nixpkgs/pull/480436

The checkout will be slower as it fetches history (I assume there's no way to fetch only history _since_ the base commit?).

IIUC, the actual eval report should have the same perf cost as before; it does one eval per system per nix version, in addition to the usual "compare" eval done on all PRs.
