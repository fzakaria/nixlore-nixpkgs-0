From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: sigsuspend autoconf probe fails in new darwin stdenv sandbox
Date: Sun, 26 Apr 2026 01:09:51 +0000
Message-ID: <513543.c4320964919@nixpkgs.nixlore.dev>
In-Reply-To: <513543@nixpkgs.nixlore.dev>
References: <513543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513543#issuecomment-4320964919
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After digging through it I'm fairly sure this is a regression from [#508474](https://github.com/NixOS/nixpkgs/pull/508474) (`darwin: migrate source releases from apple-sdk to darwin`). The build still succeeds, but the resulting zsh binary embeds a race-prone signal-handling path that loses SIGCHLD wakeups.

Per the labels, that PR caused zero rebuilds. So it is essentially not possible that it caused any regression at all.

(I say “essentially” because it did actually manage to turn up a cursed Nix–Lix evaluation strictness discrepancy that broke the release checks due to unexpected evaluation failures, but that has nothing to do with actual builds using the resulting packages, which are identical before and after.)
