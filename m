From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Mon, 04 May 2026 21:17:32 +0000
Message-ID: <516228.c4374550568@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#issuecomment-4374550568
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so just to rule out the overlay I use, I just tried building the attribute `config.boot.zfs.package` on a plain NixOS configuration I have for a Repair Cafe. This is building locally, on a Intel workstation running NixOS 25.11. I used `--rebuild` to build it, so I wasn't using the cache.

The error is persistent, and the issue is still that the derivation is trying to write to `/usr/share/bash-completion/completions`, which is definitely wrong. I wonder why no one else seems to have raised this as a bug until now.
