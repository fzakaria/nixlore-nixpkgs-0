From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: introduce --run0 flag
Date: Sun, 05 Apr 2026 20:43:45 +0000
Message-ID: <507054.r4059822738@nixpkgs.nixlore.dev>
In-Reply-To: <507054@nixpkgs.nixlore.dev>
References: <507054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507054#pullrequestreview-4059822738
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> The only limitation of run0 is that it doesn't accept passwords on stdin like sudo does, so I currently have to force pty allocation using NIX_SSHOPTS='-t'. 

Please don't, this will definitely break some specific remote activation cases and I can't (and don't want) to keep support for those if we start "supporting" this kind of case officially. Allocating a TTY in SSH is messy and a hack and causes all kinds of issues.

Also, the implementation here is kind sloppy (for lack of a better word). Instead of just passing `sudo` everywhere maybe what we need is an authentication abstraction that would also make adding support for things like `doas` easier in the future.

But before that it is essential that the new flag supports remote activation without `NIX_SSHOPTS='-t'`, otherwise I simple can't accept this PR.
