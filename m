From: "androvonx95" <androvonx95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcron: 1.2.1 -> 1.2.3
Date: Wed, 22 Jul 2026 15:35:31 +0000
Message-ID: <543593.c5048176879@nixpkgs.nixlore.dev>
In-Reply-To: <543593@nixpkgs.nixlore.dev>
References: <543593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543593#issuecomment-5048176879
X-GitHub-Login: androvonx95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757
It looks like 1.2.3 added a -static flag to a new helper program (crontab-access), which choked because Nix doesn't ship a static libc by default. Since setuid doesn't work from the Nix store anyway, I just patched out the -static flag.

I've pushed the fix so mind giving it another run when you have a sec?
