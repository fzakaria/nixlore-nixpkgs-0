From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Thu, 17 Sep 2026 19:20:23 +0000
Message-ID: <563394.r5240410556@nixpkgs.nixlore.dev>
In-Reply-To: <563394@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#pullrequestreview-5240410556
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice!

Took me a minute to understand what's going on, lemme do a tl;dr:

 `#!/bin/sh` is wrong, because the wrapper-script relies on bashisms. We set `buildInputs = [ bashNonInteractive ];`, which automagically (via the patchShebangsAuto hook?) substitutes wrapper-script's hook with (at the moment):

```
#!/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh
```

... which then supports `(( $# ))` and whatnot.

Adding `#!/usr/bin/env bash` is somewhat extra, because in principle just the fixed shebang is enough (from what I've tested), but I agree it's cleaner this way.

Reviewed-by: Patryk27 <Patryk27@users.noreply.github.com>
