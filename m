From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.94.1 -> 1.95.0
Date: Fri, 17 Apr 2026 19:29:29 +0000
Message-ID: <510674.c4270728011@nixpkgs.nixlore.dev>
In-Reply-To: <510674@nixpkgs.nixlore.dev>
References: <510674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510674#issuecomment-4270728011
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be related to the order of https://github.com/tikv/jemallocator/blob/c7101ce04fda9652c41a641b35e3f5879751f496/jemalloc-sys/build.rs#L378-L383 being reversed in `0.6.1` but being reversed again upstream after it caused some issues. There hasn't been a new release so the order is still broken. Comments https://github.com/tikv/jemallocator/issues/92#issuecomment-3536269176 / https://github.com/tikv/jemallocator/issues/92#issuecomment-3574093759 sound very much like our issue.

Swapping the order `{orig_makeflags} {makeflags}` to reflect the state of upstream seems to be fixing the failure but cargo complains about the  hash of the vendor dir not matching so I couldn't run the build to verify it. What would be the best way to patch the vendor?
