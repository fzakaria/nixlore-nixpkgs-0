From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Fri, 19 Sep 2025 22:44:19 +0000
Message-ID: <444257.c3314055291@nixpkgs.nixlore.dev>
In-Reply-To: <444257@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#issuecomment-3314055291
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I found a reasonable way to do it + updated the docs. Now it's `coq.withPackages`.

I also added another small change to set `mainProgram` to `coqtop` instead of `coqide` when the latter is not built -- this makes it possible to use `nix run` in a post Coq 8.14 world:

```shell
nix run --impure --expr 'with import ./. {}; coq.withPackages (ps: with ps; [bignums])'
```
