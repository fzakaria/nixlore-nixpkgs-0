From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sat, 23 May 2026 13:13:13 +0000
Message-ID: <523349.c4525456597@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4525456597
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried booting with this PR and it doesn't work as the initrd doesn't have `/run/wrappers`.

I have a few ideas:
- build 2 different `systemd` pkgs, one for stage1, one for stage2
- create wrappers on `(u)mount` that try `/run/wrappers/run/` first and nix store's `util-linux` as a fallback for stage1.
- create those suid wrappers in stage1.
- patch systemd
