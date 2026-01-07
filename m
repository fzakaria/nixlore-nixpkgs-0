From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] fix pkgsMusl.stdenv
Date: Wed, 07 Jan 2026 02:55:15 +0000
Message-ID: <473403.r3633174216@nixpkgs.nixlore.dev>
In-Reply-To: <473403@nixpkgs.nixlore.dev>
References: <473403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473403#pullrequestreview-3633174216
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are we not gating the gnumake patches to musl? As the comment explained just above the changed code, various `libc`s have conflicting prototypes for `getopt` and `getenv`. Doing this unconditionally could break other non-`glibc` `libc`s.
