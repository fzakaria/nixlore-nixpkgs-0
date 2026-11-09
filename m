From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.2 -> 2.12.3
Date: Mon, 09 Nov 2026 16:57:22 +0000
Message-ID: <585482.c6746066450@nixpkgs.nixlore.dev>
In-Reply-To: <585482@nixpkgs.nixlore.dev>
References: <585482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585482#issuecomment-6746066450
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: the upstream netdata releases missed the `rustls-webpki` update to remove the well-known eMudhra certs. Just spotted that during the rebuild, but the `Cargo.lock` bumps are only on master, not the release tags. Should we proactively patch @rhoriguchi? See https://github.com/netdata/netdata/blob/v2.12.3/src/crates/Cargo.lock#L4626-L4627 ... should be version `0.103.16`. There may be more cargo audit findings if they don't backport their dependency bumps to the patch releases :upside_down_face:
