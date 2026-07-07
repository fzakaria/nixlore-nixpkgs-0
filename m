From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3: fix testprocess async exec failure on aarch64
Date: Tue, 07 Jul 2026 06:42:18 +0000
Message-ID: <538641.c4900912812@nixpkgs.nixlore.dev>
In-Reply-To: <538641@nixpkgs.nixlore.dev>
References: <538641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538641#issuecomment-4900912812
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.  I've updated the PR body to use the live template and replaced the canix-specific [Crossbow](https://codeberg.org/caniko/nix-crossbow) command with a standard `pkgsCross.aarch64-multiplatform` cross-build that anyone can reproduce:

```
nix build 'nixpkgs#pkgsCross.aarch64-multiplatform.sdl3' --no-link
```

Before the patch the `testprocess` test fails with `SDL_CreateProcess() should have failed`.  After the patch it passes:

```
      Start 23: testprocess
16/25 Test #23: testprocess .............. Passed    1.74 sec
100% tests passed, 0 tests failed out of 25
```
