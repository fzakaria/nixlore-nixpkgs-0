From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.git-doc: improve eval error
Date: Fri, 26 Dec 2025 16:58:25 +0000
Message-ID: <474199.c3693110787@nixpkgs.nixlore.dev>
In-Reply-To: <474199@nixpkgs.nixlore.dev>
References: <474199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474199#issuecomment-3693110787
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand the relation of this PR to #432788 or why is `gitFull.outputs` dependent upon `pkgs` v.s `pkgsLLVM` but I guess this makes sense.

Before PR #432788 `git-doc` failed the eval as:

> error: assertion '(sendEmailSupport -> perlSupport)' failed

That it's a typical way to declare "no support". `builtins.tryEval` can catch it.

Note that `pkgsLLVM` is a cross-target (thus PR #432788 changes the eval behaviour):

```
nix-repl> pkgsLLVM.stdenv.buildPlatform == pkgsLLVM.stdenv.hostPlatform
false
```

After PR #432788 `git-doc` started failing on a missing attribute:

> error: attribute 'doc' missing
