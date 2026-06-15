From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: 1.164.0 -> 1.170.0
Date: Mon, 15 Jun 2026 17:39:45 +0000
Message-ID: <528590.c4710629616@nixpkgs.nixlore.dev>
In-Reply-To: <528590@nixpkgs.nixlore.dev>
References: <528590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528590#issuecomment-4710629616
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-linux is failing,

Looks like it is already failing on current nixpkgs-unstable (fails during the `installCheckPhase`),[^1] so that may not need to block this update.

Maybe we just need to disable some tests that don't work when `buildPlatform.isAarch64`? Or maybe the tests are revealing a genuine issue with the program on ARM64?

[^1]: [Some nixvim logs](https://buildbot.nix-community.org/?#/builders/311/builds/98/steps/1/logs/stdio).
