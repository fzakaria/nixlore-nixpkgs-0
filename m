From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plumbum: only use nixpkgs ps on Linux
Date: Tue, 11 Aug 2026 08:34:41 +0000
Message-ID: <551087.c5250862427@nixpkgs.nixlore.dev>
In-Reply-To: <551087@nixpkgs.nixlore.dev>
References: <551087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551087#issuecomment-5250862427
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch — the sandbox has no `/usr/bin/ps`, so falling back to it would break the build. I have reworked the fix to deselect `test_pgrep` on Darwin instead, with a link to the upstream issue (tomerfiliba/plumbum#844) in a comment.

The upstream issue confirms the root cause: the nixpkgs-built `adv_cmds ps` lacks Apple's private process-information entitlement, so the STAT field is empty and `list_processes()` misparses rows (STAT gets shifted into the args). Deselecting the test keeps the package buildable while the parser bug is tracked upstream.
