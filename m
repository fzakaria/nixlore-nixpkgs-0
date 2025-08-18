From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `pkgsStatic` composable by not overriding all of hostPlatform
Date: Mon, 18 Aug 2025 17:31:44 +0000
Message-ID: <434771.c3197821251@nixpkgs.nixlore.dev>
In-Reply-To: <434771@nixpkgs.nixlore.dev>
References: <434771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434771#issuecomment-3197821251
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you (reasonably) are against nesting the pkgs variants selectors in the first place, but since the fix is trivial I figure you can take a look

I can assure you, none of this is trivial. Your change leads to this:

```
nix-repl> pkgsLLVM.pkgsStatic.stdenv.hostPlatform.config
"x86_64-unknown-linux-musl"

nix-repl> pkgsLLVM.pkgsStatic.stdenv.hostPlatform.libc
"glibc"
```

Nope, this is not going to work. As @emilazy pointed out, if you're interested in that, you should look at #380342 and its predecessor #303849 - and some more linked PRs in there.

Beware of getting too deep into the rabbit-hole, though...
