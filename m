From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Fri, 03 Apr 2026 06:47:27 +0000
Message-ID: <497465.c4182184435@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4182184435
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction on the Darwin cross-compilation debugging: the recursion is broader than `t3code`.

After rerunning with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`, I can reproduce the same `infinite recursion encountered` failure with a trivial package too:
- `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-instantiate --eval --strict --show-trace --impure --expr 'let pkgs = import /home/imalison/Projects/nixpkgs/.worktrees/pr-497465 { localSystem = "x86_64-linux"; crossSystem = "x86_64-darwin"; }; in builtins.toString pkgs.hello'`

That fails in the Darwin cross stack at:
- `pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix:65`

So with unsupported systems allowed, this machine can in fact be used to debug further, but the current blocker is a more general Darwin cross recursion in the package set rather than something specific to `t3code`.

I’m keeping the `t3code` host/build cleanup I pushed because it is still the correct split for native vs cross build tools and it does not break the native Linux build (`nix build -L .#t3code` still passes).
