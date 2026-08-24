From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Mon, 24 Aug 2026 10:01:44 +0000
Message-ID: <519796.c5393633454@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-5393633454
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`anytype` failure is also brought by the unnecessary concern of Nix packaging hash pinning. [The official `anytype` repo](https://github.com/anyproto/anytype-ts) has no mention on Bun version, and CI uses `latest`. And its recent CI successes prove that `anytype` works perfectly under Bun 1.14. The Bun behavioral change that alters `node_modules` hash is true, but that doesn't break anything.

And this is a deadlock:

1. Bun 1.14 update is blocked by `anytype` hash, `anytype` needs an update to change the hash.
2. When changing `anytype`'s hash, since Bun's update is blocked, its hash cannot change (otherwise build will fail). So it's also blocked.

To perfectly resolve this, I suggest update the hash of `anytype`'s `node_modules` **in this PR** as well.
