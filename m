From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sat, 09 May 2026 19:51:29 +0000
Message-ID: <518449.r4258369513@nixpkgs.nixlore.dev>
In-Reply-To: <518449@nixpkgs.nixlore.dev>
References: <518449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449#pullrequestreview-4258369513
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking this up. Flagging up front that I'd been [planning to take this PR myself](https://github.com/NixOS/nixpkgs/issues/516998#issuecomment-4409227314) based on the issue thread, where @fsnkty, @undefined-landmark, and I were still working through the design when this opened. Since the design is largely lifted from that thread, I want to make sure the implementation is sound.

The substantive concerns are below as inline comments. The biggest one is the test. As written, it only catches a regression in this specific fix, not the bug class the fix is meant to address.

Also, the PR description says "false since qBittorrent ~5.0", but the default actually flipped in qBittorrent 4.3.0. qbittorrent/qBittorrent#11847 was merged 2020-02-11 (commit `0c6c65f`) and shipped 2020-10-18 (`release-4.3.0`). This is worth correcting since the PR description gets baked into the squash-merge commit message.

I'm happy to take this over if the scope is more than you want to invest. Otherwise, the items below should be addressed before this is ready.
