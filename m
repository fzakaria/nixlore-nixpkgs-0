From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nixfmt from update scripts' shebangs
Date: Thu, 14 Aug 2025 10:46:47 +0000
Message-ID: <433588.c3187996269@nixpkgs.nixlore.dev>
In-Reply-To: <433588@nixpkgs.nixlore.dev>
References: <433588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433588#issuecomment-3187996269
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it would be possible to replace the calls to `nixfmt` in these update scripts with `nix fmt`? This would not require the shell, right?

That requires experimental features, so is probably a non-starter for some maintainers.

Additionally, (as with most flakes-commands) using `nix fmt` requires copying the current repo to store if the current repo's NAR hash is different (i.e. if the repo has changed, even if the formatter itself hasn't changed).

On the other hand, you can enter the shell once and continue to use the same formatter without re-evaluating it, regardless of whether your repo is dirty.
