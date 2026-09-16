From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot-resolver: use structuredAttrs instead of passAsFile
Date: Wed, 16 Sep 2026 08:11:04 +0000
Message-ID: <563198.c5694238423@nixpkgs.nixlore.dev>
In-Reply-To: <563198@nixpkgs.nixlore.dev>
References: <563198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563198#issuecomment-5694238423
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `__structuredAttrs` the (possibly large) variable is no longer passed to the builder as an argument, and then inside the builder, `printf` is a shell builtin which also doesn't use the arg list that causes the "argument too large" errors. This is one of the "standard" replacements that have worked well so far for many `passAsFile` removals. But I would prefer to have a way to test this.
