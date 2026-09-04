From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/problems: use generated problems for legacy field values
Date: Fri, 04 Sep 2026 13:33:33 +0000
Message-ID: <557381.c5541191716@nixpkgs.nixlore.dev>
In-Reply-To: <557381@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381#issuecomment-5541191716
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm almost certain the typechecking for meta is whats causing this. Normally nothing should care about the right hand side of the meta attributes unless used in an expression. Since the typechecking probably does some builtins.typeOf val that will force the value even if it is never really used.

But `checkMeta` is false by default for non-CI.
```nix
❯ lix repl
Lix 2.95.2
Type :? for help.
Loading 'repl-overlays'...
Added 119 variables.
nix-repl> pkgs.config.checkMeta
false
```
 So that patch wouldn't affect it.
