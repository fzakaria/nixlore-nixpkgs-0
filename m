From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Sat, 26 Jul 2025 04:23:16 +0000
Message-ID: <428430.c3121226163@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3121226163
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also I don't want to know what happens if a derivation with `{ NIX_CFLAGS_LINK = "foo"; }` is overridden to `{ NIX_CFLAGS_LINK = "foo"; env.NIX_CFLAGS_LINK = "foo -static"; }`

There will be an [evaluation error](https://github.com/NixOS/nixpkgs/blob/2ea7c1a3c4c5a1a9943d239c56140ed5dbf0c6d9/pkgs/stdenv/generic/make-derivation.nix#L790-L791). However quite a few packages already override `NIX_CFLAGS_LINK` manually so that I think it's still enough of a footgun that it should better be avoided.
