From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: enable strictDeps, enable structuredAttrs, modernize
Date: Fri, 20 Nov 2026 17:11:58 +0000
Message-ID: <590846.c7045767155@nixpkgs.nixlore.dev>
In-Reply-To: <590846@nixpkgs.nixlore.dev>
References: <590846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590846#issuecomment-7045767155
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird - do you disable `separateDebugInfo` before comparing the CA hash? That feature is [known to break CA purity](https://github.com/NixOS/nixpkgs/issues/151475).

```
[ at 4e25c1a7195b, disable separateDebugOutput ]
$ nix-build -A cairo.all -o before
[ cherry-pick this PR on top, keeping separateDebugOutput disabled ]
$ nix-build -A cairo.all -o after
$ nix store make-content-addressed before/
rewrote '/nix/store/b4sq2i0499jg6qs8x83qki20n3pv0rjf-cairo-1.18.6' to '/nix/store/n8yc9qdy0whxsn042j6b904wwqq7jb4k-cairo-1.18.6'
$ nix store make-content-addressed after/
rewrote '/nix/store/44jvc0k0qcb4hb287y5hgwwmrz6cnk7g-cairo-1.18.6' to '/nix/store/n8yc9qdy0whxsn042j6b904wwqq7jb4k-cairo-1.18.6'
$ nix store make-content-addressed before-dev/
rewrote '/nix/store/wn17xclkp9fmhs1sj2kndjbg8him087n-cairo-1.18.6-dev' to '/nix/store/fj172izzy6ar634fnwf6a9fg0ja6gkp8-cairo-1.18.6-dev'
$ nix store make-content-addressed after-dev/
rewrote '/nix/store/2azs38d557dpl9kkx0k1bpr9x55mwhv5-cairo-1.18.6-dev' to '/nix/store/fj172izzy6ar634fnwf6a9fg0ja6gkp8-cairo-1.18.6-dev'
$ nix store make-content-addressed before-devdoc/
rewrote '/nix/store/4is2p26jsxsc536z2qj133xhd5334s8x-cairo-1.18.6-devdoc' to '/nix/store/9gg9r5lkjvs69bk2ikkzx6hzachxgv3w-cairo-1.18.6-devdoc'
$ nix store make-content-addressed after-devdoc/
rewrote '/nix/store/qa3xwjsfs0xh2vmj43fhnwc7w9vh052x-cairo-1.18.6-devdoc' to '/nix/store/9gg9r5lkjvs69bk2ikkzx6hzachxgv3w-cairo-1.18.6-devdoc'
```
