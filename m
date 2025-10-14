From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{9102,9122}: drop
Date: Tue, 14 Oct 2025 21:20:30 +0000
Message-ID: <439323.c3403658733@nixpkgs.nixlore.dev>
In-Reply-To: <439323@nixpkgs.nixlore.dev>
References: <439323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439323#issuecomment-3403658733
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9.10.3 seems to have a regression related to ARMv7 cross‐compilation, at least when using `aarch64-linux` as the build platform; see the commit message of https://github.com/NixOS/nixpkgs/pull/440774/commits/94873dcbac1992ee002d7c8dfaeeb2dc31d0f125 for details. 9.10.2, 9.12.1, and 9.12.2 all succeed, so it’s just that one version that has issues. I assume it just needs a fix backporting from 9.12.1 or a bad backport reverting, but I haven’t bisected or even looked at the commit log.
