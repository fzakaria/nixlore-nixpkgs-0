From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sun, 24 May 2026 16:52:21 +0000
Message-ID: <523349.c4529394000@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4529394000
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my thoughts on the available solutions I mentioned earlier:

1. build 2 different systemd pkgs, one for stage1, one for stage2

I really don't like the idea of duplicating the package for such a simple issue, and we would even need a 3rd one to target `/usr/bin/umount` on non-NixOS systems.

2. create those suid wrappers in stage1

Not of fan of messing around with stage1 and won't solve the issue if the systemd pkg is use outside of NixOS anyway.

3. patch systemd

A patch could be created to dynamically choose the correct `umount` binary depending on the situation, root vs user, NixOS vs other OS, stage1 vs stage2.

But I think no one will be happy with having to maintain yet another nixpkgs-specific patch.

4. create wrappers on (u)mount that try /run/wrappers/run/ first and nix store's util-linux as a fallback for stage1 (and other OSes)

That the least bad solution in my opinion. It works for all use cases (stage1 and other OSes) and basically costs no maintenance burden.
