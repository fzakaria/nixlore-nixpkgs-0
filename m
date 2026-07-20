From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Mon, 20 Jul 2026 18:57:37 +0000
Message-ID: <442017.c5026030130@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#issuecomment-5026030130
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because the way we implement structuredAttrs currently, we have two (three, if you count bash arrays separately from process environment) diverging sources of truth

I think of `$NIX_ATTRS_JSON_FILE` and `$NIX_ATTRS_SH_FILE` as a representation of attributes passed to `builtins.derivation`, and the shell variables as something mutable during the Bash build flow.

The pitfall I could think of is how to determine if a variable can be changed during build. (If one reference from `$NIX_ATTRS_JSON_FILE` or `$NIX_ATTRS_SH_FILE`, they are essentially immutable during build.) Still, I lean toward establishing per-package `<pkg>.overrideAttrs` interface documentation instead of potential dark magic to change the attribute files.
