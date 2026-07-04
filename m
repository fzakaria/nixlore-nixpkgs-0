From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.warnOnInstantiate: only warn when instantiating
Date: Sat, 04 Jul 2026 10:58:27 +0000
Message-ID: <538143.c4881698634@nixpkgs.nixlore.dev>
In-Reply-To: <538143@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143#issuecomment-4881698634
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea, I am less experienced than anyone else in this thread and very very tired.

This PR does appear to reduce the number of warnings produced by `nix search`, from 19 to 13, which is probably good. But I don't know if configs which should emit the warnings still do. From a brief look, they appear likely to?

```
nix-repl> pkgs.f3d_egl
warning: 'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead.
«derivation /nix/store/k7bwncjc1jiiys6pw035lqmbai2cjw38-f3d-3.5.0.drv»

nix-repl> pkgs.python3Packages.sipsimple
warning: 'sipsimple' has been renamed to 'python3-sipsimple' to fit upstream naming
«derivation /nix/store/0xb9llx475ydkj52am241zbq5p7rr1jc-python3.13-python3-sipsimple-5.3.3.2.drv»

nix-repl> pkgs.python3Packages.typer-slim
warning: typer-slim was an alias package of typer that only depended on it and has been removed.
«derivation /nix/store/la37621s6wshwml8cg376c3by6lwcd2a-python3.13-typer-0.24.0.drv»
```

> I'd suggest that if the current behaviour is actually intended in (some) cases, then we ought to move the current implementation to an appropriately named function, with accurate docs.

If you can come up with a good name, please do. I will confirm that my intent was "I am sick and tired of `nix search` hiding the search results in the middle of a page of errors".
