From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python-updates] haskell.compiler.*: fix user's guide build with Sphinx 9
Date: Mon, 02 Feb 2026 12:09:04 +0000
Message-ID: <484745.c3834746050@nixpkgs.nixlore.dev>
In-Reply-To: <484745@nixpkgs.nixlore.dev>
References: <484745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484745#issuecomment-3834746050
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's very confusing why we are even evaluating armv7l-linux in CI in the first place and why it tries to go past the `meta.platforms`.

This happens as part of the `nix flake check`, when it evaluates dev shells on various systems:

```
checking derivation devShells.armv7l-linux.default...
```

It then goes on to try to evaluate the `treefmt` configuration, somehow ends up at ShellCheck.

Note that this all happens on the pinned nixpkgs checkout used in CI, not on the current branch (or even the target branch). So this failure really had nothing to do with this PR. Divergence between the CI code and the pinned nixpkgs for CI can lead to some odd errors in edge-cases. Did not look at it in more detail.
