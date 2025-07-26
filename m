From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Sat, 26 Jul 2025 12:27:13 +0000
Message-ID: <428430.r3058044408@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#pullrequestreview-3058044408
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Beside Jade's concern, this also breaks the `configureFlags` and `cmakeFlags` just below because the conditional has lower precedence than the attrset merge. (The bug was already there before, but only exposed with `env.NIX_CFLAGS_LINK` set while now `__structuredAttrs` is enough.)
